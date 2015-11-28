From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: gstreamer doesn't work.
Date: Sat, 28 Nov 2015 19:11:56 +0000
Message-ID: <11328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11328
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga 
When opening a media file, it'll try to download instead of stream.

At first I was testing with mp3's and I though lack of bad/ugly was the problem, but that didn't help.
[Here](https://github.com/magnetophon/nixpkgs/blob/8c44b45-borknix/pkgs/applications/networking/browsers/qutebrowser/default.nix) is my WIP, which also fixes https://github.com/NixOS/nixpkgs/issues/8568

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11328
