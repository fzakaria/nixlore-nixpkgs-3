From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python33Packages.mezzanine Fix
Date: Mon, 31 Oct 2016 15:43:28 +0000
Message-ID: <20019.c257329856@nixpkgs.nixlore.dev>
In-Reply-To: <20019@nixpkgs.nixlore.dev>
References: <20019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20019#issuecomment-257329856
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-3.3 is the only version of the 3.x series that will support this version of mezzanine (this does not affect the 2.x based versions). This version is just too outdated and requires django-1.6. This version of django is not usable with python>=3.4.
