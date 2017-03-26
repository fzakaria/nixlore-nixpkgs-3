From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Sun, 26 Mar 2017 13:07:55 +0000
Message-ID: <24346.c289282227@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-289282227
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@crocket well, there are some such developments anyway, you could look at notOS keeping in mind that taking single services from NixOS is feasible. I think non-systemd NixPkgs-based system is or will be soon feasible for a user with skills in medium-complexity system administration; I expect that doing anything non-standard with NixOS is hard without these skills.

@globin or we can get one more `enableParallelBuild` story… (I hope we won't — maybe we will even fix the `enableParallelBuild` one eventually)
