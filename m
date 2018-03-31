From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Sat, 31 Mar 2018 06:56:47 +0000
Message-ID: <20776.c377671611@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-377671611
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just now I encountered the issue again with
```
$ nixos-version
18.03pre131587.b6ddb9913f2 (Impala)
```
Grepping Nixpkgs for `kbuildsycoca5` does not show any place where it is explicitly called. Is it called from Plasma already?
