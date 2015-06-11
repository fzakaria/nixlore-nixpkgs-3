From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Package Apache Aurora
Date: Thu, 11 Jun 2015 12:02:27 +0000
Message-ID: <8043.c111106905@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043#issuecomment-111106905
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you using `impureEnvVars`? The former solution relied on limiting their usage to `mesos-deps` which had a fixed output hash. It seems to me that this PR makes the whole build impure.
