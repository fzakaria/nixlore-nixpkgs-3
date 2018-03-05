From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlc: 2.2.8 -> 3.0.2
Date: Mon, 05 Mar 2018 17:02:06 +0000
Message-ID: <35124.c370488567@nixpkgs.nixlore.dev>
In-Reply-To: <35124@nixpkgs.nixlore.dev>
References: <35124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35124#issuecomment-370488567
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar try adding `gettext` to `nativeBuildInputs`. I also needed `qtsvg` to get the qt5 GUI building but maybe that can be avoided somehow? Not sure.. Oh, and 3.0.1 was released in the mean time as well.
