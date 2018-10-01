From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix daemon: allow setting sshPublicHostKey for buildMachines
Date: Mon, 01 Oct 2018 23:34:18 +0000
Message-ID: <14017.c426098162@nixpkgs.nixlore.dev>
In-Reply-To: <14017@nixpkgs.nixlore.dev>
References: <14017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14017#issuecomment-426098162
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as the functionality implemented in 2a7fbd57ccce6a309aebc13b076eaee096987a86 still exists in Nix, I don't see any reason *not* to do this. The commit message mentions various distributed settings in which it claims the known hosts method is not convenient, too.
