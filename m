From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 04 Oct 2015 13:14:41 +0000
Message-ID: <10100.c145349408@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-145349408
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman @bjornfor  Do you have a minimal config which reproduce the lack of error message reports?  The assertions are executed when producing the toplevel of the system, which should happen in all cases.  Maybe you are using a different target for building which does not involve evaluating these assertions.
