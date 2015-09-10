From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: Fix unit tests
Date: Thu, 10 Sep 2015 05:17:01 +0000
Message-ID: <9712.c139119545@nixpkgs.nixlore.dev>
In-Reply-To: <9712@nixpkgs.nixlore.dev>
References: <9712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9712#issuecomment-139119545
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mathics explicitly only supports python 2.6 and 2.7 in the current release: https://github.com/mathics/Mathics/blob/v0.8/setup.py#L30
