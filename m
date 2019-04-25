From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix regression in zarith-dependent libraries
Date: Thu, 25 Apr 2019 06:58:11 +0000
Message-ID: <60094.c486543912@nixpkgs.nixlore.dev>
In-Reply-To: <60094@nixpkgs.nixlore.dev>
References: <60094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60094#issuecomment-486543912
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that this breaks `zarith` on OCaml 4.08.
