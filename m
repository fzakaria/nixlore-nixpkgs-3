From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] imake: only use tradcpp on Darwin
Date: Wed, 05 Dec 2018 18:47:44 +0000
Message-ID: <51578.c444597757@nixpkgs.nixlore.dev>
In-Reply-To: <51578@nixpkgs.nixlore.dev>
References: <51578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51578#issuecomment-444597757
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I think this looks okay... The main reason for using tradcpp everywhere is so that we have some consistency between Darwin & Linux - if it breaks on one it will be more likely to break on the other. But, if this fixes something, it looks like a good idea.
