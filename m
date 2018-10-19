From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Fri, 19 Oct 2018 19:21:30 +0000
Message-ID: <48715.c431471108@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431471108
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, though I have not tested it, cleanups seem sensible. It took me a few moments to see what happened to `overrides` but I suppose that's an internal detail nobody is likely to depend on?
