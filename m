From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Plasma_does_not_support_PulseAudio=E2=80=99s_module-gsettin?= =?utf-8?q?gs?=
Date: Wed, 29 Jun 2022 04:48:40 +0000
Message-ID: <47938.c1169530124@nixpkgs.nixlore.dev>
In-Reply-To: <47938@nixpkgs.nixlore.dev>
References: <47938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47938#issuecomment-1169530124
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for follow up.
I now have `programs.dconf.enable = true;` and paprefs can enable virtual output successfully. However KDE config still have the checkbox unticked and does *not* see the virtual device (though the virtual device is visible and operational through pavucontrol)

Will open a new one.
