From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: init at 9.1.0 (released today)
Date: Mon, 06 May 2019 04:03:59 +0000
Message-ID: <60860.c489495120@nixpkgs.nixlore.dev>
In-Reply-To: <60860@nixpkgs.nixlore.dev>
References: <60860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60860#issuecomment-489495120
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer need musl patch, didn't check history but doesn't apply and matches my memory of things: f6344621a00a12bc7f97bbc515736e0623cac973 

I can submit separately if you'd prefer, but adding a `gcc9Stdenv` attribute and entry in the cc-wrapper tests: 3ac768c620c2c602a02cb6fab3b23d69e5818d58
