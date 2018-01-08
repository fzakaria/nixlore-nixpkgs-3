From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Mon, 08 Jan 2018 11:04:00 +0000
Message-ID: <33599.c355937490@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-355937490
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👎 on this. Checks are typically very unreliable and non-deterministic. So expect massive breakage and perpetually broken channels if we enable checks by default. Also, of course, build times will increase massively.
