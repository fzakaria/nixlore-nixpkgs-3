From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Thu, 12 Mar 2020 23:17:54 +0000
Message-ID: <82291.c598473698@nixpkgs.nixlore.dev>
In-Reply-To: <82291@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#issuecomment-598473698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use `qt5.wrapQtAppsHook`, or `libsForQt5.callPackage`.
