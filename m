From: "jkarpov" <jkarpov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silent microphone
Date: Sat, 08 Jan 2022 22:30:50 +0000
Message-ID: <25993.c1008165670@nixpkgs.nixlore.dev>
In-Reply-To: <25993@nixpkgs.nixlore.dev>
References: <25993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25993#issuecomment-1008165670
X-GitHub-Login: jkarpov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mic was auto muted and capture audio was off. I went through alsamixer and just messed with it.. You have to make sure auto mute is off and capture audio is on(the higher, the better your mic pics up). To see all sound options use f1 to see what sound card options you have(I'm running headphones with mic on them). f6 for sound card then see what other options you have for sound cards. If any options, mess around with them, find mic options and capture and that should do it. I fixed it without having to mess with any code. (I know this post is closed, but i hope this saves you some time and hassle).
