From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Fix .desktop file
Date: Thu, 14 May 2020 12:33:05 +0000
Message-ID: <87799.c628603205@nixpkgs.nixlore.dev>
In-Reply-To: <87799@nixpkgs.nixlore.dev>
References: <87799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87799#issuecomment-628603205
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-shell -p nixpkgs-review --run "nixpkgs-review 87799"` errors out with
> 
> ```
> usage: /nix/store/13ww51z1jlw5rsb0bvidd1nz9hiv4jfg-nixpkgs-review-2.3.1/bin/nixpkgs-review
>        [-h] {post-result,approve,merge,pr,rev,wip} ...
> /nix/store/13ww51z1jlw5rsb0bvidd1nz9hiv4jfg-nixpkgs-review-2.3.1/bin/nixpkgs-review: error: argument subcommand: invalid choice: '87799' (choose from 'post-result', 'approve', 'merge', 'pr', 'rev', 'wip')
> ```

Ooops, my bad. Should have been `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 87799"` (Note the missing `pr`)

> I also tried simply running vscodium from the PR branch and it resolves the issue for me.

Well, that's the best then :)
