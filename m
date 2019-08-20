From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: disable building Qt
Date: Tue, 20 Aug 2019 22:58:11 +0000
Message-ID: <67134.c523227004@nixpkgs.nixlore.dev>
In-Reply-To: <67134@nixpkgs.nixlore.dev>
References: <67134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67134#issuecomment-523227004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe instead of `includeWrapQtAppsHook` we could add an attribute that would disable Qt’s `mkDerivation` completely, turning it into `stdenv.mkDerivation`.
