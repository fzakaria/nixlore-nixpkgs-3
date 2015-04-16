From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular doesn't open pdf files
Date: Thu, 16 Apr 2015 14:19:54 +0000
Message-ID: <7398.c93746263@nixpkgs.nixlore.dev>
In-Reply-To: <7398@nixpkgs.nixlore.dev>
References: <7398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7398#issuecomment-93746263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many KDE packages need that you have kde enabled in configuration.nix on NixOS (due to some plugin searching and similar ugly techniques). Maybe using `kde4.wrapper` helps this issue.
