From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM GTK greeter doesn't switch to greeter VT
Date: Wed, 08 Jul 2020 05:33:58 +0000
Message-ID: <60651.c655296560@nixpkgs.nixlore.dev>
In-Reply-To: <60651@nixpkgs.nixlore.dev>
References: <60651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60651#issuecomment-655296560
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually still is an issue, I think, if you use lightdm gtk greeter and lightlocker.
For Pantheon, we don't use lightdm gtk greeter anymore so we never hit that issue.
And as of gala master, it has its own embed screenlocker in the compositor.
