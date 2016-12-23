From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GIMP on Darwin (use Quartz)
Date: Fri, 23 Dec 2016 01:14:32 +0000
Message-ID: <20658.c268924757@nixpkgs.nixlore.dev>
In-Reply-To: <20658@nixpkgs.nixlore.dev>
References: <20658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20658#issuecomment-268924757
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I don't think so. I would try getting rid of the fontconfig input and
hoping it finds coretext.
On Thu, Dec 22, 2016 at 6:49 PM Johannes Bornhold <notifications@github.com>
wrote:

> @matthewbauer <https://github.com/matthewbauer> did the fonts actually
> work in your case? I'd love to get this working, but seems I would need a
> hint to proceed.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/20658#issuecomment-268922445>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AABKXOIPYf64uNQWWvSx5GbMV4MY_HIcks5rKxqcgaJpZM4K60MV>
> .
>
