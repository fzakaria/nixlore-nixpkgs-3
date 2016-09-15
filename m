From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbound service improvements
Date: Thu, 15 Sep 2016 14:18:11 +0000
Message-ID: <18630.c247341448@nixpkgs.nixlore.dev>
In-Reply-To: <18630@nixpkgs.nixlore.dev>
References: <18630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18630#issuecomment-247341448
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is real benefit to having matching UIDs cross-system. Though, I think that benefit is most strong with something like MySQL where you might be copying those files around systems. Are we feeling like our UID pool is getting small?
