From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 11:00:55 +0000
Message-ID: <72969.c551031171@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551031171
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Unfortunately, I can&#39;t use firefox-esr-52 from old Nixpkgs checkout
>(which still has binaries in Hydra cache), as Glibc version was changed
>and is now incompatible with NixOS 19.09 (segfaults).

Does patchelfing the old binary release from Mozilla on a fresh system also fail?
