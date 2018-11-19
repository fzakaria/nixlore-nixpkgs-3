From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: use buildPackages.xsltProc in case of cross compilation
Date: Mon, 19 Nov 2018 23:13:22 +0000
Message-ID: <50804.c440076402@nixpkgs.nixlore.dev>
In-Reply-To: <50804@nixpkgs.nixlore.dev>
References: <50804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50804#issuecomment-440076402
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very interesting. 
Indeed, every instance of ${somePackage.bin}/an-elf defined in postInstall should be replaced accordingly. What else?
