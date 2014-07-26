From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix e18 cpufreq module: set setuid to freqset
Date: Sat, 26 Jul 2014 08:48:43 +0000
Message-ID: <3369.c50228245@nixpkgs.nixlore.dev>
In-Reply-To: <3369@nixpkgs.nixlore.dev>
References: <3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3369#issuecomment-50228245
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could override the enlightenment derivation with this postInstall, but aren't phases part of the package and not the module, I see no problem with the way that is now, on the contrary this looks more organized to me. Do you see some problem with it?
