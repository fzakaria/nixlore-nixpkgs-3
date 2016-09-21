From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install doesn't ask for root password anymore
Date: Wed, 21 Sep 2016 13:22:11 +0000
Message-ID: <18808.c248610411@nixpkgs.nixlore.dev>
In-Reply-To: <18808@nixpkgs.nixlore.dev>
References: <18808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18808#issuecomment-248610411
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not directly related to this issue, but the password setup phase is a point of possible failure (in the case the user make a mistake in the password check).

Would it make sense to separate the password setup in a dedicated command (`nixos-install --setup-root-password`), or to at least to add some instructions in the documentation for what to do when the password setup failed?
