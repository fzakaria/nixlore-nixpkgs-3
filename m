From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.3.1 -> 1.3.2
Date: Tue, 05 May 2020 11:45:32 +0000
Message-ID: <86857.c624006102@nixpkgs.nixlore.dev>
In-Reply-To: <86857@nixpkgs.nixlore.dev>
References: <86857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86857#issuecomment-624006102
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

It makes in `Preview` the `Live Preview` button appear.
Now I remember, it encodes some seconds of video and then allows to play/watch it in the internal player window.
Like here: https://handbrake.fr/docs/en/latest/workflow/preview-settings.html

I also do not use HandBrake mutch these days, Preview is needed, I almost never run Live Preview, run the encoding for some %s, and then looked at that sample.

Wrapper configuration of `GST_PLUGIN_SYSTEM_PATH` is not successful in enabling feature.
I may dig into it, make a deeper assessment, maybe look how they `--prefix LD_LIBRARY_PATH : "${libPath}"` and assemble its `libPath` variable.

Thank you.
