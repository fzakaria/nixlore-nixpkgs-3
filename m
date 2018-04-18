From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix CVE-2018-6951
Date: Wed, 18 Apr 2018 07:15:19 +0000
Message-ID: <39045.c382287639@nixpkgs.nixlore.dev>
In-Reply-To: <39045@nixpkgs.nixlore.dev>
References: <39045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39045#issuecomment-382287639
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks. We should also apply this patch on release 18.03.
I don't know the procedure for this kind of patch (lot of rebuilds). Once staging is merged on master, we can cherry-pick it to `18.03`?
