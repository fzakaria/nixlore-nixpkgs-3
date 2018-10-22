From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.secrets` is undocumented and appears broken
Date: Mon, 22 Oct 2018 23:54:21 +0000
Message-ID: <41608.c432032385@nixpkgs.nixlore.dev>
In-Reply-To: <41608@nixpkgs.nixlore.dev>
References: <41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41608#issuecomment-432032385
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get this to work.  I can verify that the file gets copied into the initrd under `/nix/store/<id>-extra-utils/secrets/`, and I've made sure that the values in `configure.nix` all match up, but it never finds the keyfile.
