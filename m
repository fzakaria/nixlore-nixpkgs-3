From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 2.0.0 -> 2.0.1
Date: Mon, 28 Dec 2026 21:42:16 +0000
Message-ID: <608355.c8165212762@nixpkgs.nixlore.dev>
In-Reply-To: <608355@nixpkgs.nixlore.dev>
References: <608355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608355#issuecomment-8165212762
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

librelp 2.0.1 fixes a remotely triggerable crash that was introduced in
2.0.0 (CVE-2026-151663). Only 2.0.0 is affected., And it's 1.15.0 on 26.11, so backport isn't necessary.
