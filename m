From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firewall and VM Overcommit Options
Date: Mon, 16 Nov 2015 11:34:15 +0000
Message-ID: <10193.c157003609@nixpkgs.nixlore.dev>
In-Reply-To: <10193@nixpkgs.nixlore.dev>
References: <10193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10193#issuecomment-157003609
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is uncontroversial enough, since the options default to `false`. Also, any conflicting `sysctl` settings should be caught by the `sysctlOption` option type. I'll merge it.
