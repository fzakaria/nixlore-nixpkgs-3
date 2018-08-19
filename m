From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker exposes containers' ports to the world despite firewall module being enabled
Date: Sun, 19 Aug 2018 20:05:23 +0000
Message-ID: <40507.c414152317@nixpkgs.nixlore.dev>
In-Reply-To: <40507@nixpkgs.nixlore.dev>
References: <40507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40507#issuecomment-414152317
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--iptables=false` disables networking in the containers, which, as I was using them for development, I didn't uncover so quickly. I guess docker just doesn't care about firewalls by design, so this is unfixable.

Sorry for all the trouble.
