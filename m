From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_mptcp: fix config options broken by b4a4a63cc4ed8ebd8c1fbbfb3b89a408e907045a
Date: Fri, 16 Sep 2016 22:36:54 +0000
Message-ID: <18659.c247724577@nixpkgs.nixlore.dev>
In-Reply-To: <18659@nixpkgs.nixlore.dev>
References: <18659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18659#issuecomment-247724577
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I also figured out that it was not the intended use case :-).

Le 16 septembre 2016 20:06:54 UTC+02:00, Tuomas Tynkkynen notifications@github.com a écrit :

> I was wondering how this had worked before, given that the current
> nixexpr would literally answer `"default"` (with the quotes) to the
> kconfig program... but apparently that is due to `DEFAULT_MPTCP_PM` and
> `DEFAULT_MPTCP_SCHED` not being user-selectable options so it never
> asks those questions. I guess they still are useful to keep as
> assertions...
> 
> ## 
> 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/18659#issuecomment-247668386
