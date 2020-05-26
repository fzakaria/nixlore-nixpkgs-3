From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Tue, 26 May 2020 05:20:22 +0000
Message-ID: <88456.c633812773@nixpkgs.nixlore.dev>
In-Reply-To: <88456@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#issuecomment-633812773
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at a minimum we need virtualenv bumped first to v20

That’s happened now (#88613).

> also I'm not sure how nixpkgs supports different version in `nixpkgs.python27Packages` and in python3

I don’t think there’s any reason we need to continue supporting `python27Packages.pre-commit`.
