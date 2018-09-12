From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Wed, 12 Sep 2018 20:30:23 +0000
Message-ID: <46541.c420786684@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-420786684
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, `mdadm` could also be optional. (1MB), although making it optional will break some existing configs...
