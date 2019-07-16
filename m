From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Tue, 16 Jul 2019 21:19:58 +0000
Message-ID: <64720.c511992042@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-511992042
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. This resolved the activitymanagerd failure I noted in https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-511164934

However, the plasma 5 test is still failing. A different failure. Does not appear to be a regression caused by this change. Log:

* https://gist.github.com/coreyoconnor/410e5291aebce30c611f68abcf448870

Not clear to me what failed this time.
