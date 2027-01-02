From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 10:25:39 +0000
Message-ID: <553364.c8304713255@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-8304713255
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102102539.GV5EZe8OZmI_et1HUQ1BqtfryVF6k4EuVQj12mSJGUA@z>

in retrospect, the PR description now no longer mentions a goal, raising the question: how do we validate if goals here are met?
if custom LSPs are the goal, this might be a good time to prototype one based on your work here and get a sense of what it does for them (improved features? simplify their implementation?).
