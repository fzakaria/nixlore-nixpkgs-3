From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The developPackage function generates a different hash every time
Date: Sat, 09 Apr 2022 01:18:52 +0000
Message-ID: <30331.c1093554968@nixpkgs.nixlore.dev>
In-Reply-To: <30331@nixpkgs.nixlore.dev>
References: <30331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30331#issuecomment-1093554968
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.developPackage` takes the directory as input as a `root` argument.  If the user wants to filter out certain files before passing to `developPackage`, that is their responsibility.  `developPackage` doesn't do any automatic filtering on its own.
