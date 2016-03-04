From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Fri, 04 Mar 2016 15:39:52 +0000
Message-ID: <13653.c192326901@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-192326901
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! I've got `jdk` on my `systemPackages`, but my `$JAVA_HOME` is **not** set, neither in `zsh` nor in `bash`.
With `nix-shell -p jdk`, it **is** set. I didn't even know about that hook. How is it not present for `systemPackages`?
