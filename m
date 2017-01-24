From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bye bye MD5
Date: Tue, 24 Jan 2017 18:43:35 +0000
Message-ID: <22101.c274896462@nixpkgs.nixlore.dev>
In-Reply-To: <22101@nixpkgs.nixlore.dev>
References: <22101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22101#issuecomment-274896462
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I can add a commit for that. Recently we had a MD5 usage warning on
fetchurl but it was reverted because it generated too much noise. I suppose
that now it can be adapted and re-introduced.

On Tue, 24 Jan 2017, 18:03 Michael Raskin, <notifications@github.com> wrote:

> Yes we can put an assert in fetch*. Probably a good idea now… Do we want
> to allow overriding the assert with a special parameter? Is there
> a reason not to block MD5?
>
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/22101#issuecomment-274884978>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAMsKmD-Jk8g4AUqCWRD0_py-Ei1JlQks5rVjzpgaJpZM4LshY8>
> .
>
