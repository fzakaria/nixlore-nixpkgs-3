From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: fix gitlab service
Date: Wed, 04 Oct 2017 00:42:47 +0000
Message-ID: <30066.c334019240@nixpkgs.nixlore.dev>
In-Reply-To: <30066@nixpkgs.nixlore.dev>
References: <30066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30066#issuecomment-334019240
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've rebased your commit to master (we always cherry pick from master into the release branches) and removed the added duplicated gitaly reference in all-packages.nix, because that's already defined a few lines below.
