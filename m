From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Update Haskell package set to LTS 15.11 (plus other fixes)
Date: Sun, 17 May 2020 05:03:53 +0000
Message-ID: <86961.c629743869@nixpkgs.nixlore.dev>
In-Reply-To: <86961@nixpkgs.nixlore.dev>
References: <86961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86961#issuecomment-629743869
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peti, ccb81f56cf6b5f1769c32b3638783717c7746694 seems to have a very negative effect on building haskell packages on my machine. I frequently see loads of 100+, on a 8 core (16 virtual, `Intel(R) Core(TM) i9-9900K CPU @ 3.60GHz`) machine. I've not done any detailed benchmarking but this can't be good. Do you have a script I can run to generate some compile times on my machine?

![image](https://user-images.githubusercontent.com/857308/82136325-5edb1880-983f-11ea-98aa-532fba94d8c2.png)
