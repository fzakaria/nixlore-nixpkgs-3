From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed: very ancient version of nwjs
Date: Mon, 19 Mar 2018 15:22:13 +0000
Message-ID: <37361.c374250873@nixpkgs.nixlore.dev>
In-Reply-To: <37361@nixpkgs.nixlore.dev>
References: <37361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37361#issuecomment-374250873
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, the author is no longer actively developing Zed anymore:
https://zef.me/how-to-abandon-open-source-d5ebbc6e45e5

I happen to know him personally, but as far as I know he has no interests
in doing any major additional developments any time soon. Of course, I can
always ask but I think I already know the answer. :)

For me it's fine if it gets removed.

On Mon, Mar 19, 2018 at 3:38 PM Maximilian Bosch <notifications@github.com>
wrote:

> I’d be in favor of a drop; people will complain if they still use it, if
> that happens we can restore & update, or the package is pulled outside of
> nixpkgs until someone can push and maintain a recent update.
>
> In fact I agree with you, I've observed this "restore & update" pattern
> with some bigger applications (especially web-services) and I think that
> this is unneeded extra-work for the nixpkgs maintainers and release
> managers before each release.
>
> Before I file a patch to either {drop it,mark it as broken} or fix the
> dependency issue, I'd like to check two things before:
>
>    - is there any active fork? I'd like to ensure that the project is
>    actually dead/unresponsive or does it have a working/maintained fork?
>    - check in the IRC if there are active zed users (I don't use it, I
>    just fixed the derivation to help @svanderburg
>    <https://github.com/svanderburg> to get rid of npm2nix). If there are
>    any, we should ask them to take over maintenance (or ask them to create
>    their own overlay)
>
> I'll try to have a deeper look into it tonight, when I know more and have
> an actual opinion on how to proceed, I'll leave a comment here.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/37361#issuecomment-374234623>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABGY96uSvYuHr5WTCrtYoWOTgDWQ8zVPks5tf8LMgaJpZM4Svsfb>
> .
>
