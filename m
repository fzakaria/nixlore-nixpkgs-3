From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Llvm Multiple versions
Date: Tue, 28 Jan 2014 14:46:28 +0000
Message-ID: <1607.c33484099@nixpkgs.nixlore.dev>
In-Reply-To: <1607@nixpkgs.nixlore.dev>
References: <1607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1607#issuecomment-33484099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it depends what one wants. If the aim is to conserve the state of these at some historical points, then it's good to do it this way. There are quite a lot of updates in expressions for packages like llvm -- I don't think anyone will always push the same changes into four files, so they will just diverge...

And it's not just about _factoring the common bits_... similar files are in fact a history of the same file, with most changes not depending on the version.
