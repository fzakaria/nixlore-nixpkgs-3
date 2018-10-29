From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: give details on test failure
Date: Mon, 29 Oct 2018 09:34:17 +0000
Message-ID: <49378.c433843835@nixpkgs.nixlore.dev>
In-Reply-To: <49378@nixpkgs.nixlore.dev>
References: <49378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49378#issuecomment-433843835
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats hard in a non-reproducible case like https://github.com/NixOS/nixpkgs/pull/49249. And either way it is easier if you don't have to hunt for the log (R doesn't make it quite obvious where the actual logs can be found).

That said I had to add the `failureHook` anyways to debug #49249 so I just made this PR to save the trouble next time. If you don't think its necessary/don't like it I'm not that invested and I'm fine with this being closed.
