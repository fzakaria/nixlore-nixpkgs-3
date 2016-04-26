From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: use PyPI mirror
Date: Tue, 26 Apr 2016 12:29:40 +0000
Message-ID: <15001.c214723440@nixpkgs.nixlore.dev>
In-Reply-To: <15001@nixpkgs.nixlore.dev>
References: <15001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15001#issuecomment-214723440
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `nox` is comparing drv paths: https://github.com/madjar/nox/blob/master/nox/nixpkgs_repo.py#L80
