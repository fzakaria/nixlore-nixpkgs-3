From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git commands fail on OS X due to Apple's custom SSH config options
Date: Wed, 12 Jan 2022 01:32:04 +0000
Message-ID: <15686.c1010539978@nixpkgs.nixlore.dev>
In-Reply-To: <15686@nixpkgs.nixlore.dev>
References: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-1010539978
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussion around using apple's openssh fork instead of upstream openssh is in https://github.com/NixOS/nixpkgs/issues/62353.
We can consider this issue working as intended, and the workaround for it is to use `IgnoreUnknown` in your ssh configuration.
