From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests/systemd.nix is broken
Date: Tue, 27 Aug 2019 18:42:02 +0000
Message-ID: <67555.c525431695@nixpkgs.nixlore.dev>
In-Reply-To: <67555@nixpkgs.nixlore.dev>
References: <67555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67555#issuecomment-525431695
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#66984 is unrelated, but by adding a new subtest for the things introduced in this PR we noticed the other subtest was broken in master. I didn't bisect yet.
