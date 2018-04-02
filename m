From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine requires unfree libspotify to build
Date: Mon, 02 Apr 2018 15:27:09 +0000
Message-ID: <38315.c377955250@nixpkgs.nixlore.dev>
In-Reply-To: <38315@nixpkgs.nixlore.dev>
References: <38315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38315#issuecomment-377955250
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're right. I can have a look at the internals of `Clementine`, but it
should be possible to use some sort of feature flag to optionally enable
using libspotify %)

On Mon, Apr 2, 2018 at 1:14 PM, Jaakko Luttinen <notifications@github.com>
wrote:

> @Ma27 <https://github.com/Ma27> Yes, I understood that. I meant to say
> that perhaps Clementine shouldn't require such unfree packages by default.
> And as far as I understand, the packaging of Clementine tries to achieve
> that but there's something wrong because it doesn't work.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/38315#issuecomment-377909259>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AFvwBFSLGOLiiuqDCgCG6lmBitBmlb0dks5tkggrgaJpZM4TDJph>
> .
>
