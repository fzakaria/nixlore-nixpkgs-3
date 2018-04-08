From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google cloud image for 18.03 is not public.
Date: Sun, 08 Apr 2018 23:36:56 +0000
Message-ID: <38623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38623
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unable to download the public google cloud image, 

### Steps to reproduce
```
$ gsutil cp gs://nixos-images/nixos-image-18.03.131802.4b4bbce199d-x86_64-linux.raw.tar.gz ./
AccessDeniedException
```

Can confirm the other very outdated images are downloadable.

## Technical details

The bucket object is not world readable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38623
