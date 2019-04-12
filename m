From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: remove gpg symlink
Date: Fri, 12 Apr 2019 16:20:50 +0000
Message-ID: <57946.c482636011@nixpkgs.nixlore.dev>
In-Reply-To: <57946@nixpkgs.nixlore.dev>
References: <57946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946#issuecomment-482636011
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, it seems that the core issue with tomb is it's wrapping, to set the `PATH`. `tomb` is written in zsh while the wrapper is in bash.
