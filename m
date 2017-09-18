From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] updating jetbrains channels; made unknown channel error non-fatal
Date: Mon, 18 Sep 2017 22:03:49 +0000
Message-ID: <29312.c330369410@nixpkgs.nixlore.dev>
In-Reply-To: <29312@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312#issuecomment-330369410
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick question/suggestion - would it be possible to utilized the nix CI
to do some of this manually, and generate pull requests automatically using
the github API?

On Mon, Sep 18, 2017 at 6:02 PM, Brandon Barker <brandon.barker@gmail.com>
wrote:

> Ah, I see. Normally I'd say yes but I'm super busy this week with some
> work deadlines and won't get a chance - please feel free to do this. I just
> used a local intelliJ derivation in my nix-env as a failsafe to get
> something going in my nix environment.
>
> On Fri, Sep 15, 2017 at 3:02 PM, Jörg Thalheim <notifications@github.com>
> wrote:
>
>> You can use git-reset to undo the commits and then add one commit per
>> package update, with commit messages in the following style:
>>
>>    - clion: 2017.2.1 -> 2017.2.2
>>    - gogland: 172.3757.46 -> 172.3968.45
>>
>> The perl script update can be just one commit. And then just do git-push
>> force.
>>
>> —
>> You are receiving this because you were mentioned.
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/29312#issuecomment-329871973>, or mute
>> the thread
>> <https://github.com/notifications/unsubscribe-auth/AA37jmre6AB3q8mW8aBl9IVE-9KuzKZkks5sisnLgaJpZM4PWIFX>
>> .
>>
>
>
>
> --
> Brandon Barker
> brandon.barker@gmail.com
>

--
Brandon Barker
brandon.barker@gmail.com
