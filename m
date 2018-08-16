From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Thu, 16 Aug 2018 16:12:53 +0000
Message-ID: <45105.c413600457@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-413600457
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we will uncover bugs, where we implicitly covered dlopen with our rpath? In any case we would also be closer to the macOS port so we have the same behavior on both platforms, which is a good thing.
