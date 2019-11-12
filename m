From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: create simple tests for all builtin languages
Date: Tue, 12 Nov 2019 13:45:45 +0000
Message-ID: <53999.c552899436@nixpkgs.nixlore.dev>
In-Reply-To: <53999@nixpkgs.nixlore.dev>
References: <53999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53999#issuecomment-552899436
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have tests for everything but `golang` now (and then some). If somebody stumbles on a golang problem, it should be simple enough to add a test for that. So far nobody has complained though.
