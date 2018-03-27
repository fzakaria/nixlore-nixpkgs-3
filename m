From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox configuration problem
Date: Tue, 27 Mar 2018 07:22:44 +0000
Message-ID: <37898.c376423553@nixpkgs.nixlore.dev>
In-Reply-To: <37898@nixpkgs.nixlore.dev>
References: <37898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37898#issuecomment-376423553
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `saved-telemetry-pings` is created no matter what: I build firefox 52 with these [patches](https://github.com/rnhmjoj/firefox-patches/tree/esr) and it has always been like this, it seems. I do `ln -s /dev/null saved-telemetry-pings` (and other directories) because I haven't had time to look into patching this garbage out.

My advise is to stop using anything from mozilla at all.
