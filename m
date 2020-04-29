From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add missing include path to pkg-config files
Date: Wed, 29 Apr 2020 16:15:40 +0000
Message-ID: <86317.c621314164@nixpkgs.nixlore.dev>
In-Reply-To: <86317@nixpkgs.nixlore.dev>
References: <86317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86317#issuecomment-621314164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better to find out what is setting the `QMAKE_DEFAULT_INCDIRS` since otherwise we need to nullify it in every package using `qt_module.prf` (e.g. qtsvg).
