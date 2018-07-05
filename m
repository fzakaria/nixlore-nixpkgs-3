From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Thu, 05 Jul 2018 22:26:52 +0000
Message-ID: <42994.c402870715@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-402870715
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://mesonbuild.com/Release-notes-for-0-47-0.html

`-Dauto_features=disabled` should probably be added to `mesonFlags` in the setup hook.
