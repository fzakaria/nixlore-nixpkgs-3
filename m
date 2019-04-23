From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] kde_applications: 18.12.03 -> 19.04.1; kdeFrameworks: 5.56 -> 5.58; plasma-5: 5.15.3 -> 5.15.5
Date: Tue, 23 Apr 2019 11:16:19 +0000
Message-ID: <60035.c485760488@nixpkgs.nixlore.dev>
In-Reply-To: <60035@nixpkgs.nixlore.dev>
References: <60035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60035#issuecomment-485760488
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eep, sorry!

https://github.com/dtzWill/nixpkgs/commit/ca173a30bf054931dbd469724d9ff69afa930a0e

And not sure what problem you're seeing, I found I needed to disable fb
support w/19.03.90 (19.04rc2?):
(hopefully this was fixed and is not needed!)

https://github.com/dtzWill/nixpkgs/commit/7d9d45aea1bab86239426e9c3a9993a2f14c8960

Investigating, sorry! :)

On Tue, 23 Apr 2019 02:00:47 -0700, Paul TREHIOU <notifications@github.com> wrote:
> I added qtnetworkauth but `kdepim-runtime` is still not compiling (see the PR description)
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/60035#issuecomment-485714500Non-text part: text/html
