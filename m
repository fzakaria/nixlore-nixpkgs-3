From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Sun, 12 Oct 2014 19:53:25 +0000
Message-ID: <4493.c58819762@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58819762
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp, thank you very much for your detailed feedback and your suggestions how to improve the contribution! I highly appreciate it!

About whether to have these modules next to the vim packages. You're right, they would somehow belong there. But as I haven't found any module definitions in the definitions under pkgs/... so far, I thought they would not belong there. Especially as there is nixos/modules/programs/..., where similar modules are placed. What would you suggest? Where would be the best place to put the modules under?
