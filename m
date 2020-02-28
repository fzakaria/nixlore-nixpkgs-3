From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy{,3}: use openssl_1_1
Date: Fri, 28 Feb 2020 18:26:34 +0000
Message-ID: <81300.c592662482@nixpkgs.nixlore.dev>
In-Reply-To: <81300@nixpkgs.nixlore.dev>
References: <81300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81300#issuecomment-592662482
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about good stress tests for PyPy in general, but building `nextpnr` should exercise it a a fair bit through use of `icestorm`; those are the packages I maintain so they're what prompted this update.
