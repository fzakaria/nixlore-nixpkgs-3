From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Tue, 17 Sep 2019 18:06:34 +0000
Message-ID: <63899.c532335807@nixpkgs.nixlore.dev>
In-Reply-To: <63899@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#issuecomment-532335807
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kdeconnect won't work at all without those ports open,and it won't even give any error message

Right. But most nixos options don't automatically open the firewall, even though opening the firewall is the "correct" thing to do in many cases.

I guess this is a bit different than running a webserver, since that _can_ be accessed via localhost, whereas for this program that doesn't make sense.

On the other hand, you're pretty likely to see the openFirewall option when you search for kdeconnect in nixos config options.

Let's get input from other community members.

Please fix git history so that it's ready to merge.
