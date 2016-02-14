From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel2200BGFirmware: init at 3.1
Date: Sun, 14 Feb 2016 17:51:50 +0000
Message-ID: <12992.c183938437@nixpkgs.nixlore.dev>
In-Reply-To: <12992@nixpkgs.nixlore.dev>
References: <12992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12992#issuecomment-183938437
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm please. Also why are you in maintainers.nix but you do not have an "Official Nix/Nixpkgs/NixOS member" badge? Maybe message vcunat for one?
@lukasepple please only accept code review from official maintainers or official contributors of nixpkgs. You can spot them because they have "Official Nix/Nixpkgs/NixOS member" to the right of their name in comments.

> I'm not 100% sure on the behavior if hardware.enableAllFirmware is also enabled. The firmware should probably be appended to the list instead (or added in enableAllFirmware).
> 
> Looking good. Let me know when it's tested on your computer.

Please lets not do code review like this.
