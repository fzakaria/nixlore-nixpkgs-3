From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All options should have types
Date: Thu, 21 Jan 2021 19:36:16 +0000
Message-ID: <76184.c764887643@nixpkgs.nixlore.dev>
In-Reply-To: <76184@nixpkgs.nixlore.dev>
References: <76184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76184#issuecomment-764887643
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably cc @Infinisil do you have any idea why `services.compton` shows up here? It's `mkAliasOptionModule`'d to `services.picom` but the type does not seem to be properly applied (showing as `types.unspecified`).
