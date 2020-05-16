From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Sat, 16 May 2020 20:40:23 +0000
Message-ID: <76787.c629702968@nixpkgs.nixlore.dev>
In-Reply-To: <76787@nixpkgs.nixlore.dev>
References: <76787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787#issuecomment-629702968
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I've opened #87979 regarding the packaging of the tools in `contrib/` (mainly Grimshot).

(Thought I'd also mention this here since we discussed it a bit and it was an optional TODO:)
> Will be done later in a separate PR:
> - [ ] Grimshot (should we ship the dependencies by default?)
>   - Extra tools in contrib/ aren't installed by default but we could e.g. create an additional package >     like sway-contrib. (or sway-tools, sway-extras, etc.).
