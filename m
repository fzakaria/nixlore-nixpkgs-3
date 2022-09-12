From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config does not correctly determine current UUID
Date: Mon, 12 Sep 2022 16:08:30 +0000
Message-ID: <62444.c1243963961@nixpkgs.nixlore.dev>
In-Reply-To: <62444@nixpkgs.nixlore.dev>
References: <62444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62444#issuecomment-1243963961
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be a way to fix this issue ? What should be done to not rely on the cache of blkid or force it to refresh, is there a flag we could use ? Or a kernel module to reload to refresh blkid's cache ?
Maybe using, the `-g` flag ?
![image](https://user-images.githubusercontent.com/14914796/189702898-88b4bff1-ec5f-4001-88b2-b2ffdeb987c9.png)

I can make a PR for that if you think, it would fix this issue.
