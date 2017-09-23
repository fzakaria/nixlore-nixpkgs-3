From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: add enableGitAnnex option
Date: Sat, 23 Sep 2017 08:59:43 +0000
Message-ID: <29692.c331621235@nixpkgs.nixlore.dev>
In-Reply-To: <29692@nixpkgs.nixlore.dev>
References: <29692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29692#issuecomment-331621235
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I have mentioned in the description for the new option that enabling it automatically installs the gitAndTools.git-annex package?

Not required, but add it if you like. (My thoughts: It's nice when documentation is complete like that, but the more you document the more likely it is for the documentation to become stale. Perhaps later some other package gets installed too, and then it's not unlikely that the documentation becomes inaccurate.)

> Do I need to create a GitHub issue for a simple PR like this?

No, I don't think so. (What purpose would that serve?)
