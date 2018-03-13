From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 15:55:05 +0000
Message-ID: <36881.c372716095@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372716095
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have literally been [accused of being part of the Stasi](https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367564855)

Nope, that literally was a question (like "why are you even pushing this?"), not a statement.
Secondly, note that that whole conversation wasn't addressed to anyone involved here.

Let me cite a piece of https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367864633

>> So, I follow at GitHub issues and look into `git log -p --grep pulseaudio` (seriously, just look at the log) and see this constant push for PulseAudio by
>> default. I ask myself "Why is that?" I see three possibilities: I simply don't understand something, incompetence, malice. So I ask technical questions like
>> "why do you even need it? and why do you need to link against libpulseaudio in apps that support ALSA when they would work via ALSA->PA adapter anyway?`. And
>> get no answers. Instead I get ignored and PRs get merged. So I make a PR that goes the other direction (#35041), and get :-1:s that cite same factually
>> incorrect technical arguments.
>>
>> Note that in the recently merged #35005 and ignored #35041 I'm exactly concerned that people will use arguments of #35292 for PulseAudio by default.
>>
>> Then, just as #35005 gets merged, I see #35292 pop up after the long discussion of #29250 (and by the same author as #29250!) using exactly the arguments I was
>> concerned about. I though I were dreaming, but I were not.

The last sentence is still a food for thought for me.

> and have had some PulseAudio-related PRs compared to the [systematic extermination of Jewish people](https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367500079).

Well, yes. Because

>> That poem is about social responsibility. Not connecting PA to the net in a social responsibility to our users.

and if some of you are still like "well, I don't really care about the issue", then, yes, that poem is exactly about the issue.

I specifically tried not to mention all of this in this PR because this has purely technical merits. But whatever.

@grahamc, note that in https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367837338 you accuse me of accusing some people here, but if you look at the order of messages in the original thread, you'll notice that my message wasn't even addressed to them. (The part about the statistics indeed was, and that I addressed in my reply.) Just sayin'

Please go reread https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367864633. You are free to disagree with my motivation, but you can't claim I'm simply an anti-PA cultist (but I am an anti-PA cultist), hence this whole issue should be dismissed.
