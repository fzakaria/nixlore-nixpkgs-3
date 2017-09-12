From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sphinx dependency interferes with local, non-installed sphinxcontrib packages
Date: Tue, 12 Sep 2017 22:37:19 +0000
Message-ID: <29260.c329003874@nixpkgs.nixlore.dev>
In-Reply-To: <29260@nixpkgs.nixlore.dev>
References: <29260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29260#issuecomment-329003874
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you agree?

Honestly there are too many moving parts for me to confidently assert anything. I would wait until someone in the setuptools project addresses the issue before deciding on anything: if they choose to tackle it, then presumably it's all good.

On the other hand if they kick the can then it's more complicated as I suppose the burden would fall next on Sphinx devs *and* third-party devs of the Sphinx ecosystem. (I expect the CPython folks will abide by PEP 420.) That's a lot of code and many maintainers, which could be time consuming.
