From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: tune generic-builder for more parallel build performance
Date: Fri, 12 Jun 2020 06:10:59 +0000
Message-ID: <86948.c643085500@nixpkgs.nixlore.dev>
In-Reply-To: <86948@nixpkgs.nixlore.dev>
References: <86948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86948#issuecomment-643085500
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change causes an uncomfortably high load on my poor machine.

![image](https://user-images.githubusercontent.com/857308/84470672-6d89e380-acb6-11ea-8289-c075ef0ae092.png)

I've also noticed loads of 120+ on my 8(16) core desktop, surely this can't be faster.

(sorry if I posted this before somewhere, I thought I did for another machine but couldn't find anything)
