From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 01 May 2020 15:16:58 +0000
Message-ID: <84117.c622429348@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-622429348
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine this is a pretty critical component of yuzu. 

Not so much, actually. They're working on getting it out as its not the fastest. Its currently just used as a fallback when [Dynarmic](https://github.com/MerryMage/dynarmic) doesn't have an instruction they need which is rarely the case. I'm sure you've seen that taking ages to compile.

> On a personal note, I recently ordered the parts for a PC upgrade from my ancient i7-3770 to a new shiny Ryzen 3600. I'm hoping for much faster compile times and decent speed while running and testing games on yuzu. I also preordered a Pine Phone and I'm interested in helping out with NixOS Mobile. :)

Cool! Sounds like it'll be a lot of fun.
