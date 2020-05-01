From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminator is not rendering URLs with links
Date: Fri, 01 May 2020 17:45:21 +0000
Message-ID: <86049.c622489085@nixpkgs.nixlore.dev>
In-Reply-To: <86049@nixpkgs.nixlore.dev>
References: <86049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86049#issuecomment-622489085
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters You can open a "backport" PR against release-20.03 branch. You will need to use `cherry-pick -x 8855c3a1c728a16b4a9e5e4071d7fc63ef63973a`.
