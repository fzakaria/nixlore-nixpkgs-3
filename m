From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: fixup script paths
Date: Tue, 15 Sep 2015 06:18:45 +0000
Message-ID: <9866.c140291854@nixpkgs.nixlore.dev>
In-Reply-To: <9866@nixpkgs.nixlore.dev>
References: <9866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9866#issuecomment-140291854
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that adding `python` and `perl` to the `buildInputs` attribute of the derivation is enough: the default fix-up phase will fix the shebang lines as you expect.
