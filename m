From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc/cargo outdated in nixos 16.03
Date: Wed, 12 Oct 2016 11:10:20 +0000
Message-ID: <16776.c253184928@nixpkgs.nixlore.dev>
In-Reply-To: <16776@nixpkgs.nixlore.dev>
References: <16776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16776#issuecomment-253184928
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll have this issue in every stable nixos release because the release cycle of rust stable is smaller (6 weeks) than the nixos ones. So I'd expect that `1.11.0` will cause troubles within a few month :-\
