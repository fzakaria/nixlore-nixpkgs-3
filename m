From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srcOnly: fix invocation and document
Date: Wed, 22 Apr 2020 07:51:35 +0000
Message-ID: <85750.c617613790@nixpkgs.nixlore.dev>
In-Reply-To: <85750@nixpkgs.nixlore.dev>
References: <85750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85750#issuecomment-617613790
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildInputs` argument really should be `nativeBuildInputs` if the goal is to provide some extra unpackers.
