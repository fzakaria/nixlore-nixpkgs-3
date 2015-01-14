From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asound.conf configurability (problem with sound on Dell XPS 13)
Date: Wed, 14 Jan 2015 07:21:17 +0000
Message-ID: <5755.c69878169@nixpkgs.nixlore.dev>
In-Reply-To: <5755@nixpkgs.nixlore.dev>
References: <5755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5755#issuecomment-69878169
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just going to mention that you can configure asound.conf directly from configuration.nix: `environment.etc."asound.conf".text = "blah blah";`
