From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.11.1 -> 0.13
Date: Thu, 09 Aug 2018 03:00:14 +0000
Message-ID: <44226.c411621001@nixpkgs.nixlore.dev>
In-Reply-To: <44226@nixpkgs.nixlore.dev>
References: <44226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44226#issuecomment-411621001
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix doesn't manage the configuration per se in this case, but just sets *working* defaults for astroid to produce when the new configuration file is produced.

If this concern is a roadblock, I can, of course, remove this dependency altogether (or disable it by default), but I think it'll make it for a much more confusing initial experience ("why does e-mail composition not work?")
