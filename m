From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make /var/empty immutable (with chattr +i)
Date: Tue, 06 Sep 2016 17:20:27 +0000
Message-ID: <18365.c245023354@nixpkgs.nixlore.dev>
In-Reply-To: <18365@nixpkgs.nixlore.dev>
References: <18365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18365#issuecomment-245023354
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar it's probably just me not being a fan of chattr :wink: 
only advantage I can think of is file-system support. But it's probably not relevant because nobody has `/var` on a `tmpfs` 

btw: Does your patch work when run twice?
