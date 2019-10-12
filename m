From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Sat, 12 Oct 2019 14:40:40 +0000
Message-ID: <68809.c541330825@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-541330825
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested master with the following cherry-picked from staging

2f25cca931b549510ba79d2bfe0bd03ec468df37 (mesa: 19.1.5 -> 19.2.0)
f22e7f5de004195fb1398ab9605bfc93a7aa6412 (mesa: 19.2.0 -> 19.2.1)
c0c69261dfdfe581f880d4eb3fd0f3aad7ce0715 (SDL2: patch build with mesa 19.2)
53a97c34478e4790ddfa3540d754d87cf423fd81(mesa's llvm: 7 -> 9)

and everything seems to be working fine.
