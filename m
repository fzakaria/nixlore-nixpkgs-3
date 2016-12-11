From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 07:42:10 +0000
Message-ID: <20905.c266268294@nixpkgs.nixlore.dev>
In-Reply-To: <20905@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#issuecomment-266268294
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is strange there is not a common mechanism to handle these passwords in nixos. In fact, I'm not really fan of the way proposed here but it does the job in the context of this PR. I think we could open a topic to implement a clean and common way to do this. I haven't time on this for now.

Moreover, I tryied complex  options definitions and submodule and either option type seems to be fragile, especially with default values.
