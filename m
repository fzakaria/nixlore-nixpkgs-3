From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Mon, 22 May 2017 11:59:29 +0000
Message-ID: <25658.c303079929@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-303079929
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 
> seems sensible, but this might break things outside of nixpkgs and requires fixing in nixpkgs (which should be manageable)

I have added a commit to this PR that does this (upgrading the default versions of Jane Street packages for Ocaml 4.03). nox-review tells me that it doesn't break anything in nixpkgs but this could break things outside of nixpkgs of course. I have no strong opinion on this upgrade commit so if someone opposes it, I will remove it not to delay the merge of this PR.
