From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis: disable for pull requests
Date: Mon, 13 Nov 2017 14:08:50 +0000
Message-ID: <31605.c343929273@nixpkgs.nixlore.dev>
In-Reply-To: <31605@nixpkgs.nixlore.dev>
References: <31605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31605#issuecomment-343929273
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with this too.
Travis jobs provided _some_ level of information _sometimes_ in the past but was not to be trusted entirely and now we get those informations from the different Borg checks.
And we can still run a `nox-review` on our own for the big PRs.
