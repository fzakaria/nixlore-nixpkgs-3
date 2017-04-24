From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add skypeforlinux beta (new)
Date: Mon, 24 Apr 2017 21:11:03 +0000
Message-ID: <25155.c296823451@nixpkgs.nixlore.dev>
In-Reply-To: <25155@nixpkgs.nixlore.dev>
References: <25155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25155#issuecomment-296823451
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh all right, let's use attribute name `skype_5` and name `skypeforlinux-beta-$version` ? Microsoft calls this client `skypeforlinux` so I chose this name to avoid any more confusion. The new skype client is more compatible, but it is more "heavyweight" and still lacks some features, such as calls to landline/mobile. Also there exist pidgin integration and skype call recorder, which will not work with the new client. So I don't think we'll get rid of skype 4 soon.
