From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at 0.4.1
Date: Sun, 03 Feb 2019 22:56:44 +0000
Message-ID: <53407.c460097039@nixpkgs.nixlore.dev>
In-Reply-To: <53407@nixpkgs.nixlore.dev>
References: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407#issuecomment-460097039
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that makes sense now.

I'll change the default for multilib to false, in case users still want to have a single package that can handle both types of binaries.
