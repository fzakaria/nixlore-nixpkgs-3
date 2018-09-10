From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use Haskell stack to create a new project on Ubuntu
Date: Mon, 10 Sep 2018 02:05:39 +0000
Message-ID: <39296.c419766832@nixpkgs.nixlore.dev>
In-Reply-To: <39296@nixpkgs.nixlore.dev>
References: <39296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39296#issuecomment-419766832
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running into this again elsewhere, I saw https://github.com/bos/wreq/issues/5#issuecomment-108086543

The workaround is to install `apt install netbase`; not sure what the equivalent nixos package is yet.
