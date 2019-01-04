From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conan doesn't build since it was updated to 1.6.0
Date: Fri, 04 Jan 2019 08:36:06 +0000
Message-ID: <45395.c451383983@nixpkgs.nixlore.dev>
In-Reply-To: <45395@nixpkgs.nixlore.dev>
References: <45395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45395#issuecomment-451383983
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed and updated the package in https://github.com/NixOS/nixpkgs/pull/53380.
However there is actually not much use for `conan` environments with `nix` so I am not sure about mantaining it.
