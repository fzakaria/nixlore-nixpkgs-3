From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] kde_applications: 18.12.03 -> 19.04.1; kdeFrameworks: 5.56 -> 5.58; plasma-5: 5.15.3 -> 5.15.5
Date: Mon, 06 May 2019 20:17:56 +0000
Message-ID: <60035.c489760994@nixpkgs.nixlore.dev>
In-Reply-To: <60035@nixpkgs.nixlore.dev>
References: <60035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60035#issuecomment-489760994
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 06 May 2019 10:49:11 -0700, Paul TREHIOU <notifications@github.com> wrote:
> @dtzWill in the kdepim-runtime package was qca-qt5 mandatory for runtime ? (because it's building fine without it)

I believe I added it after inspecting build logs / the build system
files themselves -- it wasn't strictly required but when I asked myself
"should the PIM runtime be able to use the 'qt crypto architecture'?"
it seemed better to make the mistake of unnecessarily including it :).

But honestly it was mostly on a whim, so if there's reason to drop it
then it probably should be investigated / discussed :).

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/60035#issuecomment-489711138Non-text part: text/html
