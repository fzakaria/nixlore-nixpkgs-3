From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbiyosys: add smt solver backends as optional deps
Date: Sat, 19 Oct 2019 21:28:53 +0000
Message-ID: <71402.c544198784@nixpkgs.nixlore.dev>
In-Reply-To: <71402@nixpkgs.nixlore.dev>
References: <71402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71402#issuecomment-544198784
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me. Is there any downside to including the non-default solvers as optional deps defaulting to false? That way they're still wrapped up with the package, but won't add to build/download weight.
