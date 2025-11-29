# media_sorter

A Bash utility to organize and deduplicate your media files (pictures and videos) using EXIF metadata and `rdfind`.

## Features

- Removes duplicate files using `rdfind`
- Sorts pictures by EXIF date into `YYYY/MM/DD` folder structure
- Copies videos to a flat `videos/` directory
- Optional deletion of original files
- Includes a man page and installer script

## Installation

### Prerequisites

Make sure the following tools are installed:

bash
sudo apt install rdfind exiftool


*Install the script and man page*

bash
sudo./install_media_sorter.sh


This will:

- Install `media_sorter.sh` to `/usr/local/bin/media_sorter`
- Install the man page to `/usr/local/share/man/man1/media_sorter.1.gz`
- Update the man page index

*Usage*

bash
media_sorter -i <input_folder> -o <output_folder> [options]


*Options*

- `-i <path>`: Input folder containing media files (required)
- `-o <path>`: Output folder to store organized files (required)
- `--sort-pictures`: Sort pictures into folders by year/month/day using EXIF metadata
- `--delete-original`: Delete original files after processing
- `-h`, `--help`: Show help message

*Example*

bash
media_sorter -i ~/Downloads/media -o ~/Pictures/organized --sort-pictures --delete-original