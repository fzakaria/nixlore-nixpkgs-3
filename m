From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Improve antiquotations in multiline strings.
Date: Wed, 29 Jun 2016 13:28:17 +0000
Message-ID: <16598.c229355308@nixpkgs.nixlore.dev>
In-Reply-To: <16598@nixpkgs.nixlore.dev>
References: <16598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16598#issuecomment-229355308
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still unsure about this, as the parser modifies its behavior mid-way, and this obviously adds (one bit of) state to nix expressions.
This however is sufficient to ensure binary support and a smooth transition to the new semantics.

@nbp, as this idea comes back from a discussion at NixCon, your comments are much welcome.
