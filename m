From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.6 -> 0.10.0
Date: Mon, 26 Nov 2018 19:13:40 +0000
Message-ID: <50597.c441760916@nixpkgs.nixlore.dev>
In-Reply-To: <50597@nixpkgs.nixlore.dev>
References: <50597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50597#issuecomment-441760916
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b thanks for noticing! I am not so sure about the semantics of the release notes. If I am not mistaken, _heptio-ark_ is only available as a CLI in nixpkgs (no NixOS service). The breaking changes pertain to the server-side components (living in a Kubernetes cluster) afaict. Should I still mention it in _nixos/doc/manual/release-notes/rl-1903.xml_?
