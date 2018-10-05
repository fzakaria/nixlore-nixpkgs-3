From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Plasma_does_not_support_PulseAudio=E2=80=99s_module-gsettin?= =?utf-8?q?gs?=
Date: Fri, 05 Oct 2018 22:45:08 +0000
Message-ID: <47938.c427518075@nixpkgs.nixlore.dev>
In-Reply-To: <47938@nixpkgs.nixlore.dev>
References: <47938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47938#issuecomment-427518075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`module-gconf` was replaced with `module-gsettings` in https://github.com/NixOS/nixpkgs/pull/43160. Not really sure how would gconf module help for your use case, though.
