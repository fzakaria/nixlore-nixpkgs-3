From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Thu, 13 Jul 2017 16:40:53 +0000
Message-ID: <24563.c315134146@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-315134146
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your tip Thomas, my laptop is back in business!

And thanks for looking into this!

On Thu, Jul 13, 2017 at 4:55 AM Thomas Tuegel <notifications@github.com>
wrote:

> Thanks!
>
> One way to mitigate this temporarily would be to disable session saving.
> In System Settings > Startup and Shutdown > Desktop Session choose Start
> with an empty session under On Login.
>
> It seems that most of the saved programs have paths in
> /run/current-system/sw/ which is good. The only offenders seem to be
> powerdevil and kdeconnect. I wonder if this is due to their being started
> by D-Bus. Their service files may need to be changed; I will investigate
> that.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-315056605>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AO8LK7zYKBfywNXaQAxt6pUTabScrC67ks5sNgXBgaJpZM4Mw0Ir>
> .
>
