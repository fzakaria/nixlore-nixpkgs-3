From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Fri, 30 Jan 2015 20:09:37 +0000
Message-ID: <5966.c72262646@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-72262646
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the `pkgs.mkDefaultApps` idea. I will refactor few things that are bothering me and move the script somewhere else (any suggestions?), but I will leave `services.xserver.defaultApps`, at least for now.
