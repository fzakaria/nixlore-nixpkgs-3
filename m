From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.12.1 -> 0.12.2
Date: Tue, 21 Jan 2020 23:30:28 +0000
Message-ID: <77785.c576935992@nixpkgs.nixlore.dev>
In-Reply-To: <77785@nixpkgs.nixlore.dev>
References: <77785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77785#issuecomment-576935992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, thank you for mentioning it.

Still doesn't look right, I'm afraid.  Notice how there's no avatar
shown next to the commits on GitHub?  You'll also need to do
git commit --amend --reset-author to tell Git to change the metadata
in the Author field (as opposed to just the Committer field).
