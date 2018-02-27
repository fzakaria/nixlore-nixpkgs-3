From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_kicad_=E2=80=94_build_error?=
Date: Tue, 27 Feb 2018 18:22:24 +0000
Message-ID: <35836.c368976206@nixpkgs.nixlore.dev>
In-Reply-To: <35836@nixpkgs.nixlore.dev>
References: <35836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35836#issuecomment-368976206
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the system log (journalctl ...). It should list some OOM stuff from the kernel if that's what happened.
