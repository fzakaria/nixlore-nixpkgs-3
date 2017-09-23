From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim module: allow to set global vimrc
Date: Sat, 23 Sep 2017 18:33:22 +0000
Message-ID: <28925.c331661392@nixpkgs.nixlore.dev>
In-Reply-To: <28925@nixpkgs.nixlore.dev>
References: <28925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28925#issuecomment-331661392
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I improved this module a bit, so i added `enable` option that installs vim regardless if it's set as `defaultEditor`. Also `vimrc` can be set regardless if `enable` or `defaultEditor` options are set.
