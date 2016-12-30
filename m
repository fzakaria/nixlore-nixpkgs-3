From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Fri, 30 Dec 2016 11:25:08 +0000
Message-ID: <21327.c269761019@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-269761019
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, this is a feature and not a bug :) See https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269756654 for a solution that doesn't require modifying `buildFHSUserEnv`, if you really, really need this.
