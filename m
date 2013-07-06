From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/php fpm
Date: Sat, 06 Jul 2013 17:39:35 +0000
Message-ID: <487.c20557919@nixpkgs.nixlore.dev>
In-Reply-To: <487@nixpkgs.nixlore.dev>
References: <487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487#issuecomment-20557919
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I've wanted to review this for a long time. I looked over it when you first posted it, but it was (and still is) a bit over my head. I've looked at it again now and the code seems clean and I do agree with merging the expressions for increased code reuse.

I didn't mean to pick on the commit message and _not_ talk about the code, but I didn't really feel I could contribute much on the code part. Also, I think that commit messages should describe what the patch does (typically "what" + "why"). In this case the commit message has gotten out of sync with the commit after a rebase and I don't think it's right to expect others to rewrite commit messages just because it doesnt take a long time to do. It is the job of the submitter to have the correct commit message.
