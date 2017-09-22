From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: release-17.09 channel update breaks my NixOS configuration
Date: Fri, 22 Sep 2017 18:05:19 +0000
Message-ID: <29673.c331520056@nixpkgs.nixlore.dev>
In-Reply-To: <29673@nixpkgs.nixlore.dev>
References: <29673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29673#issuecomment-331520056
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-bisect says that 4ddf1959d0f88eb48511a510c93b748a1793be86 is the commit that causes the breakage (which is plausible since I do have dovecot enabled).

Ping @qknight.
