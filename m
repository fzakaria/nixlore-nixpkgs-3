From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Tue, 27 Mar 2018 11:35:38 +0000
Message-ID: <21471.c376492588@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-376492588
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when everything is cross-compiled, will the hashes of something
cross-compiled on platform A to platform T be the same as platform B to T?

On Tue, Mar 27, 2018 at 1:15 PM Linus Heckemann <notifications@github.com>
wrote:

> Said alternative is setting the build_alias, host_alias and target_alias
> environment variables. However, I'm not sure if this is really a desirable
> solution, both because it'll only work for autotools-based configure
> scripts and because I'm not sure this way of setting the platforms is
> actually considered a public/documented/stable interface by autotools.
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-376487828>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlkAUjoLYAcY44QQdUpda1jG27RR7ks5tih9pgaJpZM4LXFz4>
> .
>
