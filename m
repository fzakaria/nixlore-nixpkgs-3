From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: Qt4 -> Qt5, disable emu-compatibility.com in About menu
Date: Sat, 30 Sep 2017 11:51:25 +0000
Message-ID: <29899.c333303617@nixpkgs.nixlore.dev>
In-Reply-To: <29899@nixpkgs.nixlore.dev>
References: <29899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29899#issuecomment-333303617
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One might still want to build the derivation with OpenAL if they don't like SDL handling sound for whatever reason. I'd leave FreeGLUT as well. Since Doxygen presumably isn't used (but still recognized by the build system) I'll drop it from inputs.
