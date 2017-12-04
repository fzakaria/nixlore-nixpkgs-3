From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 04 Dec 2017 18:53:31 +0000
Message-ID: <24986.c349065948@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349065948
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar That sounds like a good idea, adding the ability to choose which dictionaries to use could be customized with install options in the future. 

I've never tried using the dictionary so I'm not sure how they work, but I tried enabling word suggestions and the keyboard would no longer open, so something must be wrong. 
_EDIT: Just needed to enable the atspi service_

I have found Upstream to be very responsive to issues in the past so I'm sure if we asked them they would give us a hand.

At least now the core functionality of the keyboard is working though, which is great for accessibility on NixOS. The current alternative xvkbd _works_, but Onboard is a much better keyboard.

If you think it is ready to merge, to make things easier should I squash my commits?

---

@jtojnar Thanks for all your help getting things working properly, your help is much appreciated.
