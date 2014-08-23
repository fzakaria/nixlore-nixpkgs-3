From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] S6
Date: Sat, 23 Aug 2014 04:54:06 +0000
Message-ID: <3725.c53142818@nixpkgs.nixlore.dev>
In-Reply-To: <3725@nixpkgs.nixlore.dev>
References: <3725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3725#issuecomment-53142818
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure where in the pkgs hierarchy to put s6. It's not a server in the sense that clients connect to it. Unfortunately, systemd and upstart are both in the linux-specific section, so there is no existing example.
