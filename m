From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Tue, 05 Nov 2019 21:48:51 +0000
Message-ID: <70352.c550037026@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-550037026
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, sorry for a stupid question, but how does this work? If I am reading `meson.build` correctly, `want_importd` requires `zlib`, but it is not in `buildInputs`.

I guess things which are not explicitly deactivated are enabled on demand!
