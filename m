From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: 0.8.2 -> 0.9.2
Date: Fri, 26 Apr 2019 09:09:21 +0000
Message-ID: <60212.r231052927@nixpkgs.nixlore.dev>
In-Reply-To: <60212@nixpkgs.nixlore.dev>
References: <60212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60212#pullrequestreview-231052927
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commit message should tell why the override was necessary.

Or even better: A comment in the sourcecode. So that we know when to remove the override (probably when switching to a newer python version as python3).
