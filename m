From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Remove the requirement for dir-prefix from includes
Date: Sun, 29 Nov 2020 11:07:18 +0000
Message-ID: <57131.r540469236@nixpkgs.nixlore.dev>
In-Reply-To: <57131@nixpkgs.nixlore.dev>
References: <57131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57131#pullrequestreview-540469236
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m a bit confused as to what the correct header installation is. Creating a symlink might not be that big a deal, but aren’t some packages simply using incorrect incorrect include statements? In that case they just have to fail and nixpkgs should not be providing workarounds for that.

Do other nodejs distribution packages generally provide both locations? I would really appreciate  some background on this if possible.
