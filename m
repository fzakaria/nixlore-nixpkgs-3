From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: add up/down scripts for xl2tpd
Date: Fri, 22 Jul 2016 10:53:56 +0000
Message-ID: <17037.c234514992@nixpkgs.nixlore.dev>
In-Reply-To: <17037@nixpkgs.nixlore.dev>
References: <17037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17037#issuecomment-234514992
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz, no, I've never used networkmanager before. I've tried networkmanager. It works for me now. But l2tp plugin cannot be configured from terminal that may be inconvenient in some situations. Anyway I'm please with your advice.
What about this PR? It still has a potential fix for `pppd` (libredirect). Also, I can move all configuration stuff to `environment.etc`.
