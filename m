From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Thu, 01 Sep 2016 13:31:32 +0000
Message-ID: <18185.c244079148@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-244079148
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have used my nixpkgs config to set Python 3 as the default, and have only encountered a few packages requiring Python 2 so far. I can help put in PRs to make sure they use `python2` (or `python2.tiny` / `python2.small` / `python2-stripped` ) instead of `python3`.

Maybe the python infra should automatically use the smaller version when `python`/`python2` is a build input?
