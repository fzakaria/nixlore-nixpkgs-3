From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.42.4 -> 1.43.0
Date: Wed, 02 Jan 2019 20:29:52 +0000
Message-ID: <53181.c450975920@nixpkgs.nixlore.dev>
In-Reply-To: <53181@nixpkgs.nixlore.dev>
References: <53181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53181#issuecomment-450975920
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops!
Okay I thought of that but couldn't find a mention of that policy
in pango's docs, so wasn't sure.

On the bright side, this might make 1.44 or w/e easier when it comes..
hehe

On Wed, 02 Jan 2019 04:44:26 -0800, Jan Tojnar <notifications@github.com> wrote:
> I agree. Sometimes we do use unstable versions – for example, when it brings such important feature as colour emoji and is stable enough. But in this case there are still some bugs from meson translation and no obvious benefit. For instance, it seems pc files’ `Requires` key are different; we might need to re-evaluate `propagatedBuildInputs`.
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/53181#issuecomment-450854614Non-text part: text/html
