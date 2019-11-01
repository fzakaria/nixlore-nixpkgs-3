From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kresd: Support setting the amount of threads
Date: Fri, 01 Nov 2019 10:20:31 +0000
Message-ID: <72014.r310379544@nixpkgs.nixlore.dev>
In-Reply-To: <72014@nixpkgs.nixlore.dev>
References: <72014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72014#pullrequestreview-310379544
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh no... I remember now, it will refuse this style.
> [system] when run under systemd-style supervision, use single-process only

We'll need to go the way of templated systemd services, as packaged in other officially supported distros.  Well, temporarily we might patch this check, as it's not useful anymore IIRC, but that's probably not worth it.
