From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos module for accepting licenses
Date: Thu, 13 Aug 2015 13:14:06 +0000
Message-ID: <9234.c130664594@nixpkgs.nixlore.dev>
In-Reply-To: <9234@nixpkgs.nixlore.dev>
References: <9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9234#issuecomment-130664594
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't know. I don't really want us to start reproducing Nixpkgs config options in NixOS. I mean, you can already set

```
  nixpkgs.config.allowUnfree = true;
```
