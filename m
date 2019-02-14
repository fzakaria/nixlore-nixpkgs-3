From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve perl shebang lines by switching to `use lib ...;`
Date: Thu, 14 Feb 2019 22:36:27 +0000
Message-ID: <55786.r204007049@nixpkgs.nixlore.dev>
In-Reply-To: <55786@nixpkgs.nixlore.dev>
References: <55786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55786#pullrequestreview-204007049
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! If we do decide to go this route, I would recommend adding some test or a setup-hook to make sure these lines don't exceed the 128 limit. I seem to think python had a similar issue?

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
