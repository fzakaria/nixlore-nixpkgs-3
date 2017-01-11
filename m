From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables: Issues with additional chains (iptables -N)
Date: Wed, 11 Jan 2017 21:12:40 +0000
Message-ID: <21737.c271995945@nixpkgs.nixlore.dev>
In-Reply-To: <21737@nixpkgs.nixlore.dev>
References: <21737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21737#issuecomment-271995945
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr Yes, I could use that option (or reset the complete firewall first with `networking.firewall.extraCommands` to get rid of the predefined rules, which is another issue imho), however that's more like a dirty hack than a real solution for me - I. e. this doesn't work for me (#33C3).

But thanks for sharing that :smile:

I guess opening an issue for this wasn't the best idea in the first place. I'll have a closer look at the module and make a PR within the next few days, it's probably better to discuss specific changes on a PR.
