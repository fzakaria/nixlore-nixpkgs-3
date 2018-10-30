From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Tue, 30 Oct 2018 20:31:18 +0000
Message-ID: <46020.c434458278@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-434458278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 #49417 would not be enough by itself, I think; we would also need to set `strictDeps = true` everywhere.

The patch should help if the hypothesis that trimmed store paths are not cleared is correct. I am not sure that is the case, since the problematic path is in the output in full in https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431619314.
