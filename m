From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gtk : Enable wayland support on Linux
Date: Fri, 01 Jul 2016 14:38:40 +0000
Message-ID: <16617.c229964051@nixpkgs.nixlore.dev>
In-Reply-To: <16617@nixpkgs.nixlore.dev>
References: <16617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16617#issuecomment-229964051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We originally had it enabled, I think, but after introduction of `wayland-protocols` the support was silently dropped. But there probably aren't many nix+wayland users, too.
