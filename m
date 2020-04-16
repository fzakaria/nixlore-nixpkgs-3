From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.25.1 -> 2.25.3 [security]
Date: Thu, 16 Apr 2020 06:07:35 +0000
Message-ID: <85277.c614435051@nixpkgs.nixlore.dev>
In-Reply-To: <85277@nixpkgs.nixlore.dev>
References: <85277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85277#issuecomment-614435051
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 19.09 I think we should choose the conservative option.

For 20.03 the clean way would also be the conservative fix of this PR, #85277, as 2.26 slightly changes behaviour on `git rebase` ([Changelog](https://github.com/git/git/blob/master/Documentation/RelNotes/2.26.0.txt)). On the other hand, 20.03 is not yet officially released, so an update to 2.26 can be argued for.
