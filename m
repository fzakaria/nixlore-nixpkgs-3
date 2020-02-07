From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: fall back to resize2fs -M if exact resize fails
Date: Fri, 07 Feb 2020 20:34:02 +0000
Message-ID: <79368.c583598644@nixpkgs.nixlore.dev>
In-Reply-To: <79368@nixpkgs.nixlore.dev>
References: <79368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79368#issuecomment-583598644
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but comparing our current resize thing, with `-M` do you know what drawbacks there may be?
