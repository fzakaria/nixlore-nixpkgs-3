From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperopt: init at 0.2.2
Date: Fri, 28 Feb 2020 09:08:59 +0000
Message-ID: <74783.c592420278@nixpkgs.nixlore.dev>
In-Reply-To: <74783@nixpkgs.nixlore.dev>
References: <74783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74783#issuecomment-592420278
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe they would have to list the file(s) in their MANIFEST.in or list it as a data_dir in their `setup.py`.
> 
> A lot of packages just assume you're going to pull down their wheel and blindly install what you get from pypi.

I think that this line is supposed to do just that and add all the data automatically:
https://github.com/hyperopt/hyperopt/blob/b593d18ada68abe96e84b43055dec0cc799a5891/setup.py#L98
