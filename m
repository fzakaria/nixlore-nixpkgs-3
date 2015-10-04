From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 04 Oct 2015 11:13:56 +0000
Message-ID: <10100.c145337096@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-145337096
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ragnard, @lethalman: Do you have strong feelings about mandatory storageDriver? I think that since docker doesn't have mandatory --storage-driver=x option, neither should NixOS.

And my attempt at adding an assert failed (see https://github.com/bjornfor/nixpkgs/commit/ff74e35). So the current situation is bad and this PR will improve it, I'd like to merge.
