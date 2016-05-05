From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pytestdjango: init at 2.9.1
Date: Thu, 05 May 2016 22:11:01 +0000
Message-ID: <14684.c217294583@nixpkgs.nixlore.dev>
In-Reply-To: <14684@nixpkgs.nixlore.dev>
References: <14684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14684#issuecomment-217294583
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can you update the src to use the new `mirror://pypi/` ?  Adding `pytest = self.pytest;` is debatable but I don't think should be a blocker for merge.
