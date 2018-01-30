From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Tue, 30 Jan 2018 10:49:29 +0000
Message-ID: <31492.c361555696@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-361555696
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was planning to make a PR with the above patch for tensorflow 1.5.0, but unfortunately I got:

```
RuntimeError: module compiled against API version 0xc but this version of numpy is 0xb
```
I tried to track this down but it is daunting to even get a mapping from API versions to numpy versions. Updating to numpy 1.14 did not change the error.
