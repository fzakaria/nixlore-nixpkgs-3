From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with `linuxPackages_grsec_desktop_4_5`
Date: Mon, 18 Jul 2016 17:18:03 +0000
Message-ID: <17061.c233395612@nixpkgs.nixlore.dev>
In-Reply-To: <17061@nixpkgs.nixlore.dev>
References: <17061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17061#issuecomment-233395612
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be 10ba79450b85a4cdb105b8ee18b62e75dc7f8ac7, it caused problems on master as well. This reminds me that I need to either update or mark grsec broken on the release, it's ancient at this point ... the branches have now diverged to the point that maintaining both is a bit of a chore, however.

@danykey I recommend using grsec on unstable instead, but I'll look into at least updating the version.
