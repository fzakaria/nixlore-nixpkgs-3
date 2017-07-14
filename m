From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: add listen option
Date: Fri, 14 Jul 2017 17:26:14 +0000
Message-ID: <27287.c315417345@nixpkgs.nixlore.dev>
In-Reply-To: <27287@nixpkgs.nixlore.dev>
References: <27287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27287#issuecomment-315417345
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, It's not so trivial. What should `forceSSL` do when there are multiple addresses and ports?

Here is my attempt: https://github.com/rnhmjoj/nixpkgs/commit/e40f3bea3e20127aced4f7b806173b6868bd0724
