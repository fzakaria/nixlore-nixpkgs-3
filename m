From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shout: configure with attrs
Date: Sun, 10 Apr 2016 14:50:54 +0000
Message-ID: <14564.c207995683@nixpkgs.nixlore.dev>
In-Reply-To: <14564@nixpkgs.nixlore.dev>
References: <14564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14564#issuecomment-207995683
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ad indeed, I put back the `nullOr`, but instead of having the condition in the `preStart`, I put it back in `configFile` declaration; if `cfg.configFile` is not null, take it, otherwise generate it from `config`.
