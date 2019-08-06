From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix store on nilfs2 does not work out of the box
Date: Tue, 06 Aug 2019 23:13:31 +0000
Message-ID: <65548.c518877341@nixpkgs.nixlore.dev>
In-Reply-To: <65548@nixpkgs.nixlore.dev>
References: <65548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65548#issuecomment-518877341
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I think mounting the filesystem rw on a separate mount point is a good solution.
If I find a better one, I will file another pr. In the meantime I would consider #65748 to be quite useful on its own.
