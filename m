From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoogle: add nixos service
Date: Wed, 13 Apr 2016 01:49:23 +0000
Message-ID: <14640.c209188045@nixpkgs.nixlore.dev>
In-Reply-To: <14640@nixpkgs.nixlore.dev>
References: <14640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14640#issuecomment-209188045
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish the default was to run as nobody with at least `PrivateTmp` & maybe even without network access, the interface really should be designed so that capabilities had to be granted rather than taken away.
