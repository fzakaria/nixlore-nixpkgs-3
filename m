From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to start
Date: Fri, 05 Jun 2015 23:11:35 +0000
Message-ID: <8143.c109476186@nixpkgs.nixlore.dev>
In-Reply-To: <8143@nixpkgs.nixlore.dev>
References: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143#issuecomment-109476186
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel It's not so simple to fix permissions; what should we do if parent directory has root/700? Would be nice to do something about this, though.
@srhb Maybe try removing and rebuilding nevertheless? Also check parent directories' permissions.
