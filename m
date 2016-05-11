From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have official policy for deprecating packages
Date: Wed, 11 May 2016 07:22:47 +0000
Message-ID: <15357.c218381874@nixpkgs.nixlore.dev>
In-Reply-To: <15357@nixpkgs.nixlore.dev>
References: <15357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15357#issuecomment-218381874
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `throw` method was tried at some point, but that didn't work as that message would pop up every time `nix-env -qa` were run.
