From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-github?
Date: Mon, 16 Jan 2017 10:45:02 +0000
Message-ID: <21732.c272828595@nixpkgs.nixlore.dev>
In-Reply-To: <21732@nixpkgs.nixlore.dev>
References: <21732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21732#issuecomment-272828595
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `nix-prefetch-url -A mypackage.src` even give the right answer given that `fetchFromGitHub` uses `fetchzip`? Or is it smart enough to do same as `nix-build --hash`?
