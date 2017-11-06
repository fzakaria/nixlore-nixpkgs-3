From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 00:51:22 +0000
Message-ID: <31298.c342020396@nixpkgs.nixlore.dev>
In-Reply-To: <31298@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#issuecomment-342020396
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's another reason why I stopped going down that path for now and decided on just shipping something working. I think automation would be needed though, otherwise we would need to basically duplicate all the packaging work sage is doing for every update and the package would just stay outdated.
