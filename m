From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv is not compiled with vaapi support
Date: Fri, 23 Jun 2017 09:46:37 +0000
Message-ID: <26786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mpv is not compiled with vaapi support

### Steps to reproduce

```
nix-env -Ai nixos.mpv
mpv -hwdec=vaapi /media/movies/movie.mkv
```
Output says:
`Requested hardware decoder not compiled.`


## Technical details

* System: NixOS: 17.09pre109180.0d4431cfe9
* Nix version: 1.11.10
* Nixpkgs version: 17.09pre109180.0d4431cfe9
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26786
