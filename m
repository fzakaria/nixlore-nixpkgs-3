From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: add up/down scripts for xl2tpd
Date: Mon, 18 Jul 2016 13:36:52 +0000
Message-ID: <17037.c233330209@nixpkgs.nixlore.dev>
In-Reply-To: <17037@nixpkgs.nixlore.dev>
References: <17037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17037#issuecomment-233330209
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with @edolstra re `pkgs.writeScript`. Also would I would not put it in `/etc`, would probably use another redirect instead?
