From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Mon, 23 Jul 2018 22:41:36 +0000
Message-ID: <42075.c407223942@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-407223942
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's related to the system environment at all. I think it's the fact that Lutris ships their own non-patched versions of Wine, which can't find the required libraries to function. If I use the installed version of Wine that comes with the package instead of the Lutris built ones, my stuff works.
