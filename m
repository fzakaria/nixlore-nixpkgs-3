From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson no longer able to pick up Boost
Date: Mon, 27 Apr 2020 14:50:06 +0000
Message-ID: <86131.c620035416@nixpkgs.nixlore.dev>
In-Reply-To: <86131@nixpkgs.nixlore.dev>
References: <86131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-620035416
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. Bisecting the build to see exactly what nixpkgs commit broke things; would try with a bumped meson afterwards but I guess that would need a stdenv rebootstrap?
