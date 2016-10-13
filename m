From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when trying to switch NixOS (16.09) architecture
Date: Thu, 13 Oct 2016 19:42:46 +0000
Message-ID: <19471.c253617704@nixpkgs.nixlore.dev>
In-Reply-To: <19471@nixpkgs.nixlore.dev>
References: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471#issuecomment-253617704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a problem that even config files are built with 64-bit tools (purity!), so you would at least need some x86_64-linux build slave.
