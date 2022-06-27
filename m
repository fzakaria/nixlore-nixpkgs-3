From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Plasma_does_not_support_PulseAudio=E2=80=99s_module-gsettin?= =?utf-8?q?gs?=
Date: Mon, 27 Jun 2022 19:27:04 +0000
Message-ID: <47938.c1167788742@nixpkgs.nixlore.dev>
In-Reply-To: <47938@nixpkgs.nixlore.dev>
References: <47938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47938#issuecomment-1167788742
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haizaar This issue has been [resolved upstream](https://phabricator.kde.org/D14147) so you are best off opening a new issue. Do not forget to check whether you have `programs.dconf.enable = true;` and if there is anything in system journal.
