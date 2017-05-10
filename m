From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Wed, 10 May 2017 17:00:08 +0000
Message-ID: <25655.c300546845@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-300546845
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elitak rebar3 doesn't want to give up dependency management in any way shape or form. I have had conversations with the maintainers and they are not interested in fixing that problem. We had to do quite a number of hacky things to get it working. You are running into all that stuff. Mix was much simpler.
