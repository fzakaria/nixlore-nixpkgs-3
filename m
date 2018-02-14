From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix TZDIR paths in FHS environments
Date: Wed, 14 Feb 2018 16:16:15 +0000
Message-ID: <34961.c365658497@nixpkgs.nixlore.dev>
In-Reply-To: <34961@nixpkgs.nixlore.dev>
References: <34961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34961#issuecomment-365658497
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The potentially affected games are various games that use Mono: Stardew Valley and Press X to Not Die. I'll test the change. Probably still doesn't work if `time.timeZone` is not set (see #31393).
