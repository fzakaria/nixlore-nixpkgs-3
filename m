From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix daemon: allow setting sshPublicHostKey for buildMachines
Date: Fri, 18 Mar 2016 18:26:16 +0000
Message-ID: <14017.c198483579@nixpkgs.nixlore.dev>
In-Reply-To: <14017@nixpkgs.nixlore.dev>
References: <14017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14017#issuecomment-198483579
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `programs.ssh.knownHosts` is what we do for the static machines in the Delft buildfarm too.
