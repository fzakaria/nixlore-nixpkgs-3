From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: disable building Qt
Date: Tue, 20 Aug 2019 23:01:55 +0000
Message-ID: <67134.c523227948@nixpkgs.nixlore.dev>
In-Reply-To: <67134@nixpkgs.nixlore.dev>
References: <67134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67134#issuecomment-523227948
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is an interesting topic. When there's optional qt features I'd expect people to add `wrapQtAppsHook` manually and to not use `qt5.mkDerivation`.
