From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Testing package documentation needs elaboration.
Date: Mon, 10 Oct 2016 13:18:33 +0000
Message-ID: <18193.c252615605@nixpkgs.nixlore.dev>
In-Reply-To: <18193@nixpkgs.nixlore.dev>
References: <18193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18193#issuecomment-252615605
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue today, so bump here. I'd suggest the second approach since `sh -c $buildPhase` is just ridiculous.
