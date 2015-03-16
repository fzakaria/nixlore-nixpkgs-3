From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url fails to fetch local file (1.5G)
Date: Mon, 16 Mar 2015 15:44:07 +0000
Message-ID: <6828.c81749917@nixpkgs.nixlore.dev>
In-Reply-To: <6828@nixpkgs.nixlore.dev>
References: <6828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6828#issuecomment-81749917
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I used `sha256sum /home/ielectric/Downloads/PA_Linux_79317.tar.bz2` to get the hash and `nix-store --add-fixed` to get the file inside the store. But why does curl bark? I have 8G of memory and the file is only 1.5G so this shouldn't be a problem.
