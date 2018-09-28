From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.03/18.09 user-runtime-dir failure leaves system in bad state
Date: Fri, 28 Sep 2018 11:03:22 +0000
Message-ID: <47387.c425401420@nixpkgs.nixlore.dev>
In-Reply-To: <47387@nixpkgs.nixlore.dev>
References: <47387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47387#issuecomment-425401420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is normal for upstream systemd units. I provide a fix in in #47462
