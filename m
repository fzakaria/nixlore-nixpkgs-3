From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Include xclip in the PATH for pass
Date: Fri, 06 Jun 2014 23:14:58 +0000
Message-ID: <2840.c45393143@nixpkgs.nixlore.dev>
In-Reply-To: <2840@nixpkgs.nixlore.dev>
References: <2840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2840#issuecomment-45393143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages take a `withX11` or `guiSupport` argument. If both variants (with and without GUI) seem equally useful (more or less), we can add both package variants to all-packages.nix, so that they will be built by hydra.
