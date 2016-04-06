From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroku toolbelt is broken (in an unrecoverable manner) after deleting your ~/.heroku directory
Date: Wed, 06 Apr 2016 15:08:06 +0000
Message-ID: <14496.c206418985@nixpkgs.nixlore.dev>
In-Reply-To: <14496@nixpkgs.nixlore.dev>
References: <14496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14496#issuecomment-206418985
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me. Strange thing.
What I did for now as a workaround when digging into it:

```
export HEROKU_NODE_PATH=/nix/store/qiqms0k1mwa6zg1fc11hd4hy81bc4zc7-nodejs-5.7.1/bin/node
~/.heroku/heroku-cli
```
