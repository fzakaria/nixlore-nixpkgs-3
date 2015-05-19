From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix: khal 0.4.0 does not work with python 3
Date: Tue, 19 May 2015 23:14:28 +0000
Message-ID: <7872.c103694650@nixpkgs.nixlore.dev>
In-Reply-To: <7872@nixpkgs.nixlore.dev>
References: <7872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7872#issuecomment-103694650
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the travis error looks unreleated. Somehow tzlocal is not found despite it is passed as a build input. I have seen a similar problem a few days ago, but I forgot where the problem occured.
