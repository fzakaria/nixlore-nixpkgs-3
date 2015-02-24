From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Tue, 24 Feb 2015 16:10:36 +0000
Message-ID: <6481.c75786003@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-75786003
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra yeah and `/home` wasn't mounted when we did `nixos-install`. Later when `nixos-rebuild` was ran home wasn't recreated because of https://github.com/NixOS/nixpkgs/commit/16cf3ee9da57738899859a9031ba276061a7999f.

I'll try this again to confirm if it's fixed.
