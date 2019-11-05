From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zmalllinugz: init at 5.3.8 (linux kernel version)
Date: Tue, 05 Nov 2019 20:17:06 +0000
Message-ID: <72714.c550001050@nixpkgs.nixlore.dev>
In-Reply-To: <72714@nixpkgs.nixlore.dev>
References: <72714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72714#issuecomment-550001050
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, people's custom kernel builds should not be part of Nixpkgs.
> 
> I'll leave it open for a bit to see if there is any additional feedback.

While I agree that it is a custom kernel, I am afraid you are focusing only on the "custom" part and not on the added value. This kernel wants to be enough good to be used in any application where instead of containers for higher isolation you want to use kvm based virtual machines (Kubernetes runtimes etc.) I may have missed something, but existing kernel module based solutions make deployment considerably more complex. I am happy to discuss existing solutions but even more, I would like to grasp the philosophy of what can go in and what not. I understand that nobody wants to see garbage around here, but this is not garbage. 

My understanding is that the main motivation to contribute with expressions is to have at least as exchange the builds available in the cache. I just started to contribute and have a list of other tools I would like to contribute, but if the rules are not clear I think anyone would loose sooner or later the motivation. Obviously it is easier to loose motivation that to gain it.
