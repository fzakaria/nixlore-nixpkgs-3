From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Deadbeef_0.7.2_=E2=86=92_1.8.0?=
Date: Sat, 13 Apr 2019 15:47:45 +0000
Message-ID: <59187.c482824711@nixpkgs.nixlore.dev>
In-Reply-To: <59187@nixpkgs.nixlore.dev>
References: <59187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59187#issuecomment-482824711
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it with `nix run -f . patchelfUnstable -c patchelf --shrink-rpath wildmidi.so`. Will open an issue with patchelf.
