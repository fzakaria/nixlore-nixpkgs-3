From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11 fixes from master to release-16.03
Date: Tue, 06 Sep 2016 22:16:07 +0000
Message-ID: <18330.c245113395@nixpkgs.nixlore.dev>
In-Reply-To: <18330@nixpkgs.nixlore.dev>
References: <18330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18330#issuecomment-245113395
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn Yes, the standard kernel in 16.03 continues to work.

While I agree it isn't ideal to have made such a large upgrade, there is no indication this change has caused issues. In the future I'll look harder for a smaller upgrade.

If we need to revert and do a different patch I'd be happy to do so.
