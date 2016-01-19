From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite acpid module in a more generic way
Date: Tue, 19 Jan 2016 23:17:32 +0000
Message-ID: <12458.c173019463@nixpkgs.nixlore.dev>
In-Reply-To: <12458@nixpkgs.nixlore.dev>
References: <12458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12458#issuecomment-173019463
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I provided enough examples for users to be able to find out by themselves what are the available events. Though #12441 is better in terms of discoverability, it has the drawback of duplicating `acpid`'s options in NixOS. In other words, it makes the module more dependent on `acpid`'s internals. Isn't that what we want to avoid ?
