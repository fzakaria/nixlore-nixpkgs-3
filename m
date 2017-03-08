From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel-config: enable vanilla PaX ports
Date: Wed, 08 Mar 2017 22:00:21 +0000
Message-ID: <20965.c285183590@nixpkgs.nixlore.dev>
In-Reply-To: <20965@nixpkgs.nixlore.dev>
References: <20965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20965#issuecomment-285183590
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I wonder if anybody would seriously entertain enabling these? Though grsecurity upstream are generally not too enthused about the ports of their stuff, I *think* these make sense as stand-alone mitigations, at least conceptually (I can't speak to potential shortcomings in the ports).
