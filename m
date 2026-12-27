From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.armsx2: init at 3.0.4
Date: Sun, 27 Dec 2026 22:41:09 +0000
Message-ID: <604965.c8132291501@nixpkgs.nixlore.dev>
In-Reply-To: <604965@nixpkgs.nixlore.dev>
References: <604965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604965#issuecomment-8132291501
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame thanks for the review

> The commit should match the PR title libretro.armsx2: init at 3.0.4, also please read AI policy and include Assisted-by: in the commit.

Fixed.

> Diff with some suggested changes.

Amended the commit with your suggestions.

> Did you run a game with this exact build?

Yes (caveat below)

> If it worked, do you have shaderc in your library path?

I did have to add `shaderc` to `LD_LIBRARY_PATH` of retroarch, using `--add-rpath` is a much better solution.
