From: "tsaeger" <tsaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions on hydra
Date: Sat, 21 Mar 2020 16:58:31 +0000
Message-ID: <82893.c602072451@nixpkgs.nixlore.dev>
In-Reply-To: <82893@nixpkgs.nixlore.dev>
References: <82893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82893#issuecomment-602072451
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems related to: 060a9227c24639ca5a339fbb57b8e05a5eabb92e
reverting that commit also worked for me wrt golang on darwin.
