From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: Disable audit by default
Date: Tue, 23 Aug 2016 21:10:51 +0000
Message-ID: <17916.c241879844@nixpkgs.nixlore.dev>
In-Reply-To: <17916@nixpkgs.nixlore.dev>
References: <17916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17916#issuecomment-241879844
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with @edolstra. Also wanted to point out that although I added a module for audit, it was already enabled by default before I added it, based on kernel settings.
