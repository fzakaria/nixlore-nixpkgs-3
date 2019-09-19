From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot configure systemd sleep settings
Date: Thu, 19 Sep 2019 08:05:40 +0000
Message-ID: <68974.c533017566@nixpkgs.nixlore.dev>
In-Reply-To: <68974@nixpkgs.nixlore.dev>
References: <68974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68974#issuecomment-533017566
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to add. the actual issue of the laptop powering down was apparently related to the firmware.. it was working perfectly for more than a year.. and one day, suddenly, some bit flipped. I've updated bios, firmwares etc and it helped. laptop is back from the suspend mode as earlier

having said that, I think the issue here is still relevant - having a way to nicely override values is a good thing (my workaround is also seemingly working, so probably a low priority thing?)
