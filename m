From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gpgkey2ssh use absolute path to gpg2, fixes #11912
Date: Mon, 28 Dec 2015 07:27:03 +0000
Message-ID: <11980.c167499760@nixpkgs.nixlore.dev>
In-Reply-To: <11980@nixpkgs.nixlore.dev>
References: <11980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11980#issuecomment-167499760
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a wrapper would look simpler. See for example https://github.com/NixOS/nixpkgs/blob/95dc94575953e0186cb56654a8ec3dcbddecd93e/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix#L19
