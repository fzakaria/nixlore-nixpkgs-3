From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpc: name clash causes mutual exclusion in nix-env
Date: Thu, 24 Apr 2014 09:06:40 +0000
Message-ID: <2367.c41258588@nixpkgs.nixlore.dev>
In-Reply-To: <2367@nixpkgs.nixlore.dev>
References: <2367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2367#issuecomment-41258588
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add that renaming the package name of the library directly is a stdenv change, unfortunately, but until another rebuild we could just change the name of a user-installed one, not the one everything depends on.
