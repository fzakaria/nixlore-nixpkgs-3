From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Sat, 18 Apr 2020 19:40:12 +0000
Message-ID: <83433.c615933610@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-615933610
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this has been "fixed" in https://github.com/mongodb/mongo/commit/a66a5578d5b006cef85b16eac05c96b58c877ebe.

To quote https://www.mongodb.com/licensing/server-side-public-license/faq:

> All versions of MongoDB Community Server released prior to October 16, 2018 will continue to be licensed under the Free Software Foundation's GNU AGPL v3.0.

However I realize that this sentence is slightly ambiguous: while I interpreted it as "every release after this date is published under a new license", it seems to refer to release branches (so 3.4 would be free, but 3.6 isn't) though.

@jarjee since you authored that change (and judging from your email you seem to work for mongodb), can you clarify whether 3.4 can be considered free? In that case, the issue could be solved for now I think.
