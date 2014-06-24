From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnsmasq: Update 2.69 -> 2.71
Date: Tue, 24 Jun 2014 20:49:15 +0000
Message-ID: <3058.c47028763@nixpkgs.nixlore.dev>
In-Reply-To: <3058@nixpkgs.nixlore.dev>
References: <3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3058#issuecomment-47028763
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that I like that approach for features which require multiple packages (withConntrack in this case). It would seem inconsistent to use the "with" notation for some features but then nullable derivations for others. It also make it more clear which features you are getting with the derivation when using the "with" notation.
