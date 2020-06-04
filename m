From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to change the location of the Xorg authority file
Date: Thu, 04 Jun 2020 07:05:35 +0000
Message-ID: <15110.c638647819@nixpkgs.nixlore.dev>
In-Reply-To: <15110@nixpkgs.nixlore.dev>
References: <15110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15110#issuecomment-638647819
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not important to me anymore because I've since been using `startx` instead of a display manager. Anyway, I think the proper way to inform the display manager about the location of the authority file is setting `systemd.globalEnvironment.XAUTHORITY`.
