From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User environment not updating to system binaries/libraries (persistent)
Date: Fri, 04 May 2018 00:05:44 +0000
Message-ID: <39955.c386472539@nixpkgs.nixlore.dev>
In-Reply-To: <39955@nixpkgs.nixlore.dev>
References: <39955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39955#issuecomment-386472539
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem seems to go away when making a [VM](https://nixos.wiki/wiki/Cheatsheet) with the latest nixpkgs git.
Is this perhaps an upgrade path issue with the linker not getting updated?
