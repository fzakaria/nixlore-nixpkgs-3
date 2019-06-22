From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC needs libaacs for encrypted Blu Ray
Date: Sat, 22 Jun 2019 04:59:16 +0000
Message-ID: <63641.c504630145@nixpkgs.nixlore.dev>
In-Reply-To: <63641@nixpkgs.nixlore.dev>
References: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641#issuecomment-504630145
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er, never mind about the build errors. I updated to 93580a122e8 and I can build.

But just adding libaacs to the buildInputs does not seem to fix the problem... VLC still complains about not having an AACs parsing library. (I do have the keys as well in ~/.config/aacs.)
