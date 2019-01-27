From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-settings-daemon: bypass polkit by using an suid wrapper
Date: Sun, 27 Jan 2019 11:40:32 +0000
Message-ID: <54584.c457910426@nixpkgs.nixlore.dev>
In-Reply-To: <54584@nixpkgs.nixlore.dev>
References: <54584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54584#issuecomment-457910426
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just realized that the code that allows us to do this in is 3.31.
I could just patch this feature into the latest release.
