From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Tue, 21 Apr 2020 20:41:32 +0000
Message-ID: <81840.c617403113@nixpkgs.nixlore.dev>
In-Reply-To: <81840@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#issuecomment-617403113
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to new v0.4.1 release.

We added a workaround for the missing installation of i18n files on our side (it's caused by nixpkgs' qtbase version, QTBUG-77398), so I removed that part of the postInstall phase.
