From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cleanup; Remove old patches
Date: Tue, 23 Apr 2019 17:42:25 +0000
Message-ID: <59754.c485903872@nixpkgs.nixlore.dev>
In-Reply-To: <59754@nixpkgs.nixlore.dev>
References: <59754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59754#issuecomment-485903872
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xorg (dri_interface.h)

Was that part left out on purpose after more consideration?
I can't tell if that file is still needed for Darwin builds or `xorg`
