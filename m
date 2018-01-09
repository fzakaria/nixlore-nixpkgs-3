From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: set `ANDROID_EMULATOR_USE_SYSTEM_LIBS`
Date: Tue, 09 Jan 2018 01:06:56 +0000
Message-ID: <33634.c356147340@nixpkgs.nixlore.dev>
In-Reply-To: <33634@nixpkgs.nixlore.dev>
References: <33634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33634#issuecomment-356147340
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mesa` store path should not be in LD_LIBRARY_PATH because the libraries should come from `/run/opengl-driver/lib` (or `/run/opengl-driver-32/lib`).
