From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Emby with dotnet core
Date: Tue, 02 Oct 2018 09:54:14 +0000
Message-ID: <47658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47658
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The latest version of Emby is only available in the dotnet core version : https://github.com/MediaBrowser/Emby.Releases/releases/tag/3.5.3.0

I can't find any documentation on how to package a dotnet app in NixOS.
Help would be much appreciated !

## Current progress

I found that the dotnet-sdk package is providing the dotnet executable, is it a simple swap between mono and this ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47658
