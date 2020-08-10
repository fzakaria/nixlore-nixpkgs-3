From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] p4v: 2017.3.1601999 -> 2020.1.1946989
Date: Mon, 10 Aug 2020 18:56:48 +0000
Message-ID: <86078.c671529392@nixpkgs.nixlore.dev>
In-Reply-To: <86078@nixpkgs.nixlore.dev>
References: <86078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86078#issuecomment-671529392
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it working with:

https://github.com/corngood/nixpkgs/commit/7682a66343fdde75a2e8d7c4b2a5686956fc3729

which includes this change to patchelf:

https://github.com/NixOS/patchelf/pull/226
