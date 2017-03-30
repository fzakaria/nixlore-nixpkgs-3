From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Thu, 30 Mar 2017 17:53:14 +0000
Message-ID: <24432.c290489987@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-290489987
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great. I'll start some PRs. But I'm curious about some preferences:

  1. Do you want `php.packages`? or `phpPackages.php`? To mirror Haskell's system, I sort of prefer `php.packages` but even that isn't exactly the same.
  2. Do you want to use `makeWrapper` or my weird thing? I don't know how to use `makeWrapper` but I can learn. I just want to preserve the ability for the end user to keep cascading more INI files, which is why I used the env var.
