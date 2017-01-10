From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how should a persistent folder for a package be created?
Date: Tue, 10 Jan 2017 23:01:58 +0000
Message-ID: <21793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21793
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I have a server (this server has a nix package) that allows users to upload files, where should I be storing these files? somewhere in /var/lib/myserver? and should the server be responsible for creating this folder or should the package create it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21793
