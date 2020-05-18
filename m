From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tamzen: init at 1.11.4
Date: Mon, 18 May 2020 12:31:25 +0000
Message-ID: <87842.c630150870@nixpkgs.nixlore.dev>
In-Reply-To: <87842@nixpkgs.nixlore.dev>
References: <87842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87842#issuecomment-630150870
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you squash the subsequent changes to `tamzen` in a single commit?

If you have never done it before you can do it like this:
  - Run `git rebase -i HEAD~5`,
  - Then reorder the commits and use the `fixup` action
  - save, exit and fix the conflicts if necessary

You should keep two commits:
  1. `maintainers: add wishfort36`
  2. `tamzen: init at 1.11.4`
