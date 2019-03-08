From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: 5.7.1 -> 5.7.2
Date: Fri, 08 Mar 2019 13:30:22 +0000
Message-ID: <57072.c470928706@nixpkgs.nixlore.dev>
In-Reply-To: <57072@nixpkgs.nixlore.dev>
References: <57072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57072#issuecomment-470928706
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on my machine:
```
$(nix-build -A strongswan --argstr system x86_64-darwin)/bin/ipsec --version
Darwin strongSwan U5.7.2/K18.2.0
University of Applied Sciences Rapperswil, Switzerland
See 'ipsec --copyright' for copyright information.
```
