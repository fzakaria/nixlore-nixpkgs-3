From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03-beta tag isn't picked up by git describe
Date: Mon, 07 Mar 2016 15:16:57 +0000
Message-ID: <13737.c193293950@nixpkgs.nixlore.dev>
In-Reply-To: <13737@nixpkgs.nixlore.dev>
References: <13737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13737#issuecomment-193293950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, and it's considered a bad practice to update tags. See: https://git-scm.com/docs/git-tag, section _On Re-tagging_. I also remember how I dislike when `fetchFromGitHub` changes hash because upstream chose to force-push the tag we're fetching from.

What do we use these *-beta tags for, apart from `git describe`?
