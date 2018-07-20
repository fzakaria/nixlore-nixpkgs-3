From: "victorshoup" <victorshoup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Fri, 20 Jul 2018 15:37:24 +0000
Message-ID: <43679.c406638401@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-406638401
X-GitHub-Login: victorshoup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to open a dry file (and neither does my computer).
Could you send me a build log that is a plain text file?
Thanks.

> On Jul 20, 2018, at 8:00 AM, Timo Kaufmann <notifications@github.com> wrote:
>
> Ok. You'll have to send me more details. What's the drv file you sent me? I don't know what a drv file is.
>
> The naming of the file is a bit confusing, but that is the build log of ntl containing the failure.
>
> That said, I really doubt this is an ntl issue. First, ntl itself does use a few inline asm instructions, but these are very, very old instruction types and have not changed in many years. So that means something is configured wrong in the compiler or in some of the libraries that ntl uses. For example, perhaps the problem is with gmp.
>
> That is possible. Its hard to debug right now because I cannot reproduce the problem locally and don't have direct access to the builder that had the problem. It is just one builder in our build cluster.
>
> I'll have to try to find someone that can reproduce the failure locally.
>
> Anyway, send me detailed logs.
>
> The build log is the file with the confusing name. Are there other logs that might be helpful?
>
> You could also try running the test program that crashes in gdb and backtrace. That's probably the quickest way to figure out what's going on.
>
> Again the above issue :/ I'll try to find someone.
>
> @7c6f434c @matthewbauer did you try the build locally?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
