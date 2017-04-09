From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser WebEngine backend has SSL errors on Google domains
Date: Sun, 09 Apr 2017 19:21:12 +0000
Message-ID: <23987.c292806601@nixpkgs.nixlore.dev>
In-Reply-To: <23987@nixpkgs.nixlore.dev>
References: <23987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23987#issuecomment-292806601
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's because the patch was for 5.7 but it was removed from 17.03.
I'll backport it to 5.6 later today or tomorrow, thanks for notice!

On 04/09/2017 05:31 PM, Sean Parsons wrote:
>
> @abbradar <https://github.com/abbradar> This hasn't been pushed to
> |release-17.03| right?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/23987#issuecomment-292789335>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABHtGjkrnDhNZOytmAqWIlmbOsFw17Nnks5ruOvLgaJpZM4Mgd4w>.
>

--
Nikolay.
