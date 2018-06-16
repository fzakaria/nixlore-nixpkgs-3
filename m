From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Sat, 16 Jun 2018 20:38:18 +0000
Message-ID: <41901.c397837531@nixpkgs.nixlore.dev>
In-Reply-To: <41901@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#issuecomment-397837531
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm yes, I think you've got it!

There are a few differences between [our Gemfile.lock](https://github.com/ryantm/nixpkgs/blob/d3da316b4df65f1d444d6ed56ceb90d91405724e/pkgs/development/tools/sqlint/Gemfile.lock) and the [original](https://github.com/purcell/sqlint/blob/81a6885754e6a54f840f620ef1742d59125daa14/Gemfile.lock). Should they be the same? For example, should our Gemfile.lock list `sqlint` as a dependency when the original doesn't?
