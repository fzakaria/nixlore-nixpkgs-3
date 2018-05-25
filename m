From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test suite of Hasktags fails with GHC 8.4.2 and so I can't install it
Date: Fri, 25 May 2018 14:53:03 +0000
Message-ID: <41079.c392083291@nixpkgs.nixlore.dev>
In-Reply-To: <41079@nixpkgs.nixlore.dev>
References: <41079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41079#issuecomment-392083291
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a known issue, maybe we should disable running tests for this package?

https://github.com/MarcWeber/hasktags/issues/52
