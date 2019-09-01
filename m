From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow crashes on GPU
Date: Sun, 01 Sep 2019 07:28:51 +0000
Message-ID: <67257.c526894618@nixpkgs.nixlore.dev>
In-Reply-To: <67257@nixpkgs.nixlore.dev>
References: <67257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-526894618
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on this problem right now, the issue seems to be that CUDA drivers require LD_LIBRARY_PATH to be set in Nvidia drivers (this behavior has changed recently). I'm testing whether it helps; will make PR.

On September 1, 2019 10:19:37 AM GMT+03:00, Jean-Philippe Bernardy <notifications@github.com> wrote:
>@yorickvP  @timokau @abbradar Have any of you tried to run tensorflow
>programs on GPU after #64716 ?
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-526894023

--
Nikolay.
