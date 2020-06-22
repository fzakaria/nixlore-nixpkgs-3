From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Mon, 22 Jun 2020 17:41:53 +0000
Message-ID: <78090.c647676493@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-647676493
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s/stopped working/stopped failing/

I don’t know if the system boots at all or if the sshd crashes or if my
config is just plain wrong.

On Mon, Jun 22, 2020 at 7:40 PM Philip Patsch <philip.patsch@tweag.io>
wrote:

> The build of the image stopped working, but I didn’t get my Raspberri Pi 4
> Model B (armv7l) to accept ssh (I don’t have a mini-HDMI cable here so I
> can’t attach a monitor).
>
> I decided to just use raspian and try to nixos-infect the system instead,
> because I have no idea how to debug this.
>
> On Sun, Jun 21, 2020 at 4:53 AM Samuel Dionne-Riel <
> notifications@github.com> wrote:
>
>> If you can reproduce your issues, can you validate that, with #90119
>> <https://github.com/NixOS/nixpkgs/pull/90119> in the commit you are
>> using to build the image, the installer image works as expected?
>>
>> It should now:
>>
>>    - Mount the boot partition correctly
>>    - Use a less confusing label for the boot partition
>>
>> —
>> You are receiving this because you commented.
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-647070987>, or
>> unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AAYB5ZSZ5SRUIZZCRKXJEOTRXVYZPANCNFSM4KJBLNWQ>
>> .
>>
>
