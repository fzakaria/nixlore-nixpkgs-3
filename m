From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging is unmergeable
Date: Sun, 02 Nov 2014 15:21:50 +0000
Message-ID: <4781.c61410665@nixpkgs.nixlore.dev>
In-Reply-To: <4781@nixpkgs.nixlore.dev>
References: <4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4781#issuecomment-61410665
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All test failures I saw were due to a failing `libgpg-error-1.17` build. That issue is now fixed. Still, it's a good idea have a look at the tests anyway and maybe re-open this issue if there's still significant breakage.
