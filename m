From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.18.0 -> 0.19.0
Date: Wed, 31 Oct 2018 09:41:52 +0000
Message-ID: <49250.c434622250@nixpkgs.nixlore.dev>
In-Reply-To: <49250@nixpkgs.nixlore.dev>
References: <49250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49250#issuecomment-434622250
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for reviewing. I moved the packages you mentioned to `nativeBuildInputs` and `nodejs-slim`, too because it's only needed for the `checkPhase`. 

Also I updated `nodejs-slim-8_x` to `nodejs-slim-10_x`.
