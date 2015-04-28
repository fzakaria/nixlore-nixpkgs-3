From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added YNAB paid wine package.
Date: Tue, 28 Apr 2015 18:37:02 +0000
Message-ID: <7597.c97165185@nixpkgs.nixlore.dev>
In-Reply-To: <7597@nixpkgs.nixlore.dev>
References: <7597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7597#issuecomment-97165185
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On one hand I subjectively don't like the idea of adding Wine-emulated packages to the repository, sensing that `wine`, being a reverse-engineered runtime for a closed-source platform with a big bag'o'quirks, "should be avoided". However, `wine` is a runtime nevertheless like e.g. `python` or `java`, albeit reverse-engineered and quirky, and we have a bunch of closed-source packages already. I don't have a final opinion on this and feel that things of this kind should be written as a policy somewhere after a discussion.

Aside of that, there might be licensing issues (I'm not a lawyer!) -- can this be considered "redistribution" or perhaps "modifying"? I feel we should ask the company before packaging.
