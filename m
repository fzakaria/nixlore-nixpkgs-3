From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Fri, 15 May 2020 01:30:24 +0000
Message-ID: <87853.c628972590@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-628972590
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way for users to do that validation without pushing to github? 

Pre-commit hook maybe? But then it's more of a suggestion rather than a requirement?

> I guess I'm wondering how we'll know if we're going to merge this and have everything be broken.

This (should) only check files changed in PRs against master branch so it shouldn't break anything?
