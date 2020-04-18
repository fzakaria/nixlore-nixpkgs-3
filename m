From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Sat, 18 Apr 2020 16:33:21 +0000
Message-ID: <85253.c615899796@nixpkgs.nixlore.dev>
In-Reply-To: <85253@nixpkgs.nixlore.dev>
References: <85253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253#issuecomment-615899796
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableVaapi`does not seem to be passed to `mkChromiumDerivation`

https://github.com/primeos/nixpkgs/blob/267eefcdb7e1ee2b0c8e1714b29125517474f54f/pkgs/applications/networking/browsers/chromium/default.nix#L37
