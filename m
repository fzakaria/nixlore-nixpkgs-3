From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhc: Use Stackage LTS 4.1 to build UHC
Date: Fri, 29 Jan 2016 17:19:29 +0000
Message-ID: <12674.c176869378@nixpkgs.nixlore.dev>
In-Reply-To: <12674@nixpkgs.nixlore.dev>
References: <12674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12674#issuecomment-176869378
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, hydra builds for UHC would definitely have to be disabled, because Hydra would end up compiling many, many packages just for this build. I think that would be too expensive.
