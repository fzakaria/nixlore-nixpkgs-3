From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Mon, 27 Feb 2017 04:57:42 +0000
Message-ID: <23199.c282628254@nixpkgs.nixlore.dev>
In-Reply-To: <23199@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#issuecomment-282628254
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan As it stands now, I would expect the patch phase to fail for ghcjsHEAD, but I have not confirmed that. However, by manually inspecting the line numbers, the new `ghcjsHEAD.patch` is definitely correct for `ghc-8.0` branch, and it's not the same as `master`.
