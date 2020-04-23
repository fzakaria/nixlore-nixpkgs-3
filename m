From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srcOnly: fix invocation and document
Date: Thu, 23 Apr 2020 09:49:50 +0000
Message-ID: <85750.c618302264@nixpkgs.nixlore.dev>
In-Reply-To: <85750@nixpkgs.nixlore.dev>
References: <85750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85750#issuecomment-618302264
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edef1c: pushed the nativeBuildInputs change.

Inside of nixpkgs, `srcOnly` is used in one place and doesn't use the buildInputs (or the ellipsis)
