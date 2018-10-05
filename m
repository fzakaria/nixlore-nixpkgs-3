From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Plasma_does_not_support_PulseAudio=E2=80=99s_module-gsettin?= =?utf-8?q?gs?=
Date: Fri, 05 Oct 2018 23:26:34 +0000
Message-ID: <47938.c427524319@nixpkgs.nixlore.dev>
In-Reply-To: <47938@nixpkgs.nixlore.dev>
References: <47938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47938#issuecomment-427524319
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would call this a Plasma bug not supporting the gsettings module. Though paprefs should still work regardless of the DE used (as long as dconf is available).

System-wide PA might have issue with dconf, but then again, gconf would not work either.
