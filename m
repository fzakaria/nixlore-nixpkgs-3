From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix "nix" stdenv
Date: Sun, 28 Feb 2016 18:50:21 +0000
Message-ID: <13554.c189921630@nixpkgs.nixlore.dev>
In-Reply-To: <13554@nixpkgs.nixlore.dev>
References: <13554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13554#issuecomment-189921630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That stdenv used only `if system == "x86_64-solaris"`, it seems :-)
