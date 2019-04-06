From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fffuu: init at unstable-2018-05-26
Date: Sat, 06 Apr 2019 02:34:40 +0000
Message-ID: <52588.c480467196@nixpkgs.nixlore.dev>
In-Reply-To: <52588@nixpkgs.nixlore.dev>
References: <52588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52588#issuecomment-480467196
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure:
```
  Setup: Encountered missing dependencies:
  containers ==0.5.*
cannot build derivation '/nix/store/sgl0pfyfbrkn6irvsjnnfs2psns8v32y-env.drv': 1 dependencies couldn't be built
```
