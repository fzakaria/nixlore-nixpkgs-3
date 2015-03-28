From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename ccgo back to gccgo
Date: Sat, 28 Mar 2015 01:06:51 +0000
Message-ID: <7038.c87136080@nixpkgs.nixlore.dev>
In-Reply-To: <7038@nixpkgs.nixlore.dev>
References: <7038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7038#issuecomment-87136080
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some argument for moving this into the `gcc` expression somehow though, since it feels weird to have `cc-wrapper` be aware of `gcc`. Not sure what a nice way to do this is, really.
