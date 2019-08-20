From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Tue, 20 Aug 2019 22:56:33 +0000
Message-ID: <38535.c523226593@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-523226593
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically -- as does clearing the configuration option -- but the point
posed by this issue, and the one I'm reiterating, is it's very non-standard
to have RPS1 set by a default prompt, as well as for a distro to set a default Zsh theme

On Tue, Aug 20, 2019 at 5:49 PM Matthew Bauer <notifications@github.com>
wrote:

> @oxij <https://github.com/oxij> @matthewbauer
> <https://github.com/matthewbauer> I'm still seeing issues even with #66992
> <https://github.com/NixOS/nixpkgs/pull/66992> applied locally;
> specifically because the walter theme is setting RPS1
> [image: image]
> <https://user-images.githubusercontent.com/630909/63385642-608ab500-c36f-11e9-9f56-5b7d7da77c52.png>
>
> Does unset RPS1 help with this?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/38535?email_source=notifications&email_token=AAE2A7LMQHG7ATLKYO6CI3DQFRRGJA5CNFSM4EZLK3IKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD4XYQEA#issuecomment-523208720>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAE2A7I237D4UTPPFOWMNILQFRRGJANCNFSM4EZLK3IA>
> .
>
