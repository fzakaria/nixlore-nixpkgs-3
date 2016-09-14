From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: fix on darwin
Date: Wed, 14 Sep 2016 07:50:09 +0000
Message-ID: <18577.c246933600@nixpkgs.nixlore.dev>
In-Reply-To: <18577@nixpkgs.nixlore.dev>
References: <18577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18577#issuecomment-246933600
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with the next error on Linux (failed to fetch patch):

```
output path ‘/nix/store/sfp2k02bd1zxz5wa4icd20wjzh3a0h7r-6c6a7c2afe11c15716cdf4371fb4bf211644b7e1.patch’ has sha256 hash ‘0abg5122kisgcc8ay3barlibrgn259igsfq3ak6na9g8j5cgviw9’ when ‘0qjh6kzi06jwb40b3qp8dhmgil7kcq4kvq7cm9bhmws5j96vycy6’ was expected
```

(same on travis)
