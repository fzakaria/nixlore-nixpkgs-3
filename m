From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: use python3Packages
Date: Sun, 05 Aug 2018 09:17:57 +0000
Message-ID: <44401.c410506908@nixpkgs.nixlore.dev>
In-Reply-To: <44401@nixpkgs.nixlore.dev>
References: <44401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44401#issuecomment-410506908
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested a bit and it works well. I've rebased this to master in ad377b4cba422e3574dc535581f0aab33049ab3d. Thanks!

I've been looking at updating to 2.0 but this version changes things quite a lot so the packaging needs to be changed. I also had some issues with test failures. I'll revisit this when I have time.
