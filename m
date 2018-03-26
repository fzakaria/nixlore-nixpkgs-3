From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simp_le is broken on nixos-unstable-small
Date: Mon, 26 Mar 2018 05:38:03 +0000
Message-ID: <37689.c376051715@nixpkgs.nixlore.dev>
In-Reply-To: <37689@nixpkgs.nixlore.dev>
References: <37689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37689#issuecomment-376051715
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes I tried running that test through ofborg but the initial setup failed
somehow

On Mon, Mar 26, 2018, 1:27 AM aszlig, <notifications@github.com> wrote:

> @wmertens <https://github.com/wmertens>: Ah, okay, so this actually is a
> problem with the test itself, because we don't use an intermediate
> certificate there, fixing...
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/37689#issuecomment-376012503>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlvLzjaVltPGGLvOAUHKYVMM3mVHeks5tiCfUgaJpZM4S4VVv>
> .
>
