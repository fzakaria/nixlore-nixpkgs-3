From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Gnome 3.36.1
Date: Wed, 08 Apr 2020 15:04:36 +0000
Message-ID: <84694.c611012206@nixpkgs.nixlore.dev>
In-Reply-To: <84694@nixpkgs.nixlore.dev>
References: <84694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84694#issuecomment-611012206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently g-c-m removed calibration but g-c-c still depends on it https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/951. Perhaps we should ice g-c-m bump for now?
