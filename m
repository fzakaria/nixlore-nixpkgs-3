From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: fix build on release-19.09
Date: Sun, 13 Oct 2019 08:54:32 +0000
Message-ID: <70936.c541400078@nixpkgs.nixlore.dev>
In-Reply-To: <70936@nixpkgs.nixlore.dev>
References: <70936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70936#issuecomment-541400078
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  let us know how the `hackage-packages.nix` file is managed on the release branches?

On the release branches, no automatic updates takes place, so it's fine to edit the file manually. I do think it's a good idea to make the necessary changes in `configuration-hackage2nix.yaml ` too -- like this PR does -- so that we still *can* re-generate the file if we ever want to.
