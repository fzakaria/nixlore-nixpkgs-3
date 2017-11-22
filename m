From: "snajpa" <snajpa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick-6.9.9-21.tar.xz not available anymore
Date: Wed, 22 Nov 2017 17:45:56 +0000
Message-ID: <31943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31943
X-GitHub-Login: snajpa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upstream has updated and ImageMagick-6.9.9-21.tar.xz isn't available anymore;

example mirror status now:

http://ftp.vim.org/ftp/pub/pub/ImageMagick/

### Steps to reproduce

I was trying to install NixOS from Debian, using the 17.09 channel, but I doubt that's relevant here.

## Technical details

```
building path(s) ‘/nix/store/6fqrgpp4n11h79nvm0dgbf5pmrsl4gfz-ImageMagick-6.9.9-21.tar.xz’

trying https://www.imagemagick.org/download/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://mirror.checkdomain.de/imagemagick/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://ftp.nluug.nl/ImageMagick/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying ftp://ftp.sunet.se/pub/multimedia/graphics/ImageMagick/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (9) Server denied you to change to the given directory

trying http://ftp.sunet.se/pub/multimedia/graphics/ImageMagick/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying ftp://ftp.imagemagick.org/pub/ImageMagick/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (78) RETR response: 550

trying http://ftp.fifi.org/ImageMagick/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying ftp://ftp.fifi.org/ImageMagick/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (78) RETR response: 550

trying http://imagemagick.mirrorcatalogs.com/releases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (7) Failed to connect to imagemagick.mirrorcatalogs.com port 80: No route to host

trying ftp://imagemagick.mirrorcatalogs.com/imagemagickreleases/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (7) Failed to connect to imagemagick.mirrorcatalogs.com port 21: No route to host

trying http://distfiles.macports.org/ImageMagick/ImageMagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://bintray.com/homebrew/mirror/download_file?file_path=imagemagick-6.9.9-21.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download ImageMagick-6.9.9-21.tar.xz from any mirror
builder for ‘/nix/store/810wpc327kj3jxgjy00rlg24n8kydvvd-ImageMagick-6.9.9-21.tar.xz.drv’ failed with exit code 1
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-4-amd64, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2138.48bf1f43cd"`
 - channels(snajpa): `"nixos-17.03.1947.d77e0969a7"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31943
