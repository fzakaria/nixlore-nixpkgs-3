From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Sun, 03 Jun 2018 09:20:16 +0000
Message-ID: <40013.c394148640@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-394148640
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 you said we should set `strictDeps = false` for all Haskell builds but I've had to set `strictDeps = true` to get Taffybar to work. I'm not sure what `strictDeps` is meant to do so I'm not sure if setting it to `true` is a reasonable thing here. What do you think?
