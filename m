From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AArch64 for 18.03
Date: Wed, 07 Mar 2018 14:31:03 +0000
Message-ID: <33745.c371155957@nixpkgs.nixlore.dev>
In-Reply-To: <33745@nixpkgs.nixlore.dev>
References: <33745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33745#issuecomment-371155957
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we have to fix Hydra to allow this to build, because managing a deployment of aarch64 and linux with nixops becomes frustrating at best and impossible at worst if they don't share a common channel.
