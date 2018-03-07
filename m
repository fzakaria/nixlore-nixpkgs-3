From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AArch64 for 18.03
Date: Wed, 07 Mar 2018 16:55:02 +0000
Message-ID: <33745.c371205281@nixpkgs.nixlore.dev>
In-Reply-To: <33745@nixpkgs.nixlore.dev>
References: <33745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33745#issuecomment-371205281
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it enough to have two channels with the same revisions? Is it possible to have a repository which tracks _beginning_ of a Hydra build (as opposed to already existing channel-bump branches), and have a job that builds `aarch64` based on that?
