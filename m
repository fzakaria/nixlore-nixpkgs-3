From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with python env, wrong documentation?
Date: Thu, 28 Sep 2017 07:53:28 +0000
Message-ID: <29822.c332757953@nixpkgs.nixlore.dev>
In-Reply-To: <29822@nixpkgs.nixlore.dev>
References: <29822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29822#issuecomment-332757953
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That wouldn't be different at all, would it? The shell should parse both in
the exact same way

The problem is with the -E option

Sent from mobile. Please excuse my brevity.

On 28 Sep 2017 8:43 am, "Frederik Rietdijk" <notifications@github.com>
wrote:

> Odd. And nix-shell -p 'python35'?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/29822#issuecomment-332755494>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAt8wzQwdcSo2rJktcmQ-7XZPYFAEjPLks5sm046gaJpZM4Pk9gJ>
> .
>
