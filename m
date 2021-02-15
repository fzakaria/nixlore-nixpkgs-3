From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 15 Feb 2021 18:19:31 +0000
Message-ID: <88767.c779385415@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-779385415
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these packages should go under the gnome3 namespace. They are very closely related to gnome. And some already have plans to be moved to the gnome infrastructure, while others will probably be moved eventually
.
One option could be to make a `mobile` folder in desktops/gnome-3 and put them all in there.
