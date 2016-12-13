From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powerline commands fail due to a missing module
Date: Tue, 13 Dec 2016 20:56:21 +0000
Message-ID: <20167.c266859378@nixpkgs.nixlore.dev>
In-Reply-To: <20167@nixpkgs.nixlore.dev>
References: <20167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20167#issuecomment-266859378
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the issue. I build it using the nixpkgs revision you provided, but the execution of the above command leads to:

```
usage: powerline-config [-h] [-p PATH] {tmux,shell} ...
powerline-config: error: invalid choice: 'bash' (choose from 'tmux', 'shell')
```

cc maintainer @lovek323  Maybe you have an idea?
