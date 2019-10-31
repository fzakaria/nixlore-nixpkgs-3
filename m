From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 5.1.10 -> 6.0.4
Date: Thu, 31 Oct 2019 19:56:36 +0000
Message-ID: <70419.c548543348@nixpkgs.nixlore.dev>
In-Reply-To: <70419@nixpkgs.nixlore.dev>
References: <70419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70419#issuecomment-548543348
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How ofBorg builds is explained on [its readme](https://github.com/NixOS/ofborg)
To try and reproduce the build failure on a mac, you may also use `nix-review` 

In this instance, I think it's just that `ninja` isn't really recommended to build. Plain cmake will do just fine.
