From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Thu, 22 Feb 2018 05:23:52 +0000
Message-ID: <33371.c367571213@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-367571213
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the last time, I tried switching to [installed tests](https://github.com/NixOS/nixpkgs/issues/34987) which look more promising than the [test prototype](https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-365149130). Unfortunately, they [try to create a runtime](https://github.com/flatpak/flatpak/blob/0.11.3/tests/make-test-runtime.sh) by copying files from `/usr/lib` etc. This will need to be replaced.
