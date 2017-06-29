From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.7.7 -> 1.7.8 [For CVE-2017-7526]
Date: Thu, 29 Jun 2017 15:33:18 +0000
Message-ID: <26969.c312003995@nixpkgs.nixlore.dev>
In-Reply-To: <26969@nixpkgs.nixlore.dev>
References: <26969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26969#issuecomment-312003995
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is why I did not run it myself (not enough computation power on my laptop).

However, since this is a security related issue¹, I am not sure if it should be handled as other mass-rebuild changes (that usually go through the `staging` branch)

¹ see the release announcement to check the potential impacts, not much on bare metal hosts, potentially more problematic for virtualized hosts
