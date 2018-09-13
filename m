From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Thu, 13 Sep 2018 13:50:34 +0000
Message-ID: <46541.c421014166@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-421014166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mdadm` could be also not included based on the `stateVersion` to avoid breakages of configuration.
