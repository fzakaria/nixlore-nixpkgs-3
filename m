From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GDM wayland improvements
Date: Wed, 02 May 2018 17:33:30 +0000
Message-ID: <39615.c386058353@nixpkgs.nixlore.dev>
In-Reply-To: <39615@nixpkgs.nixlore.dev>
References: <39615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39615#issuecomment-386058353
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that a regression?

Anyway, playing with the session chooser lead me to want to get rid of our Xsession code in favour of the upstream session files – with the  `XDG_DATA_DIRS` GDM patch, I can see them but they fail for some reason. I opened an issue https://github.com/NixOS/nixpkgs/issues/39871.
