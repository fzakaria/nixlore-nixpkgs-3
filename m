From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update tweepy and chardet Python modules
Date: Thu, 14 Jan 2016 10:14:22 +0000
Message-ID: <12286.c171595218@nixpkgs.nixlore.dev>
In-Reply-To: <12286@nixpkgs.nixlore.dev>
References: <12286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12286#issuecomment-171595218
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If different versions are required then we include different versions. You can update `tweepy` to the latest version and have `tweepy_0_3 = tweepy.override` for `turses`. 
cc @garbas for `turses`.
