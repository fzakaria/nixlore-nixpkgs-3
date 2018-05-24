From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Thu, 24 May 2018 00:44:57 +0000
Message-ID: <40598.c391548927@nixpkgs.nixlore.dev>
In-Reply-To: <40598@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#issuecomment-391548927
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ: If I'm understanding correctly then the use case you're describing is the same as the autoPatchelfHook. Initially I wrote the hook for packaging proprietary games mainly because I was tired of getting runtime errors when they add a new library dependency on an upgrade. What I'm not following though is: In which ways does `icaclient` differ from most other proprietary software and why is it a problem with the hook?

Could you please post the Nix expression of that package (if the binaries are public) to show the nature of the problem?
