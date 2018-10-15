From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: Fix daemon config not being found
Date: Mon, 15 Oct 2018 06:54:12 +0000
Message-ID: <48427.c429728717@nixpkgs.nixlore.dev>
In-Reply-To: <48427@nixpkgs.nixlore.dev>
References: <48427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48427#issuecomment-429728717
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Ah yeah it worked, I just needed `patch pkgs/os-specific/firmware/fwupd/fix-paths.patch the.patch`

I'll test this PR again this evening (by just running the fwupd service).
