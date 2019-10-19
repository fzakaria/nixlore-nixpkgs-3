From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbiyosys: add smt solver backends as optional deps
Date: Sat, 19 Oct 2019 22:06:08 +0000
Message-ID: <71402.c544201057@nixpkgs.nixlore.dev>
In-Reply-To: <71402@nixpkgs.nixlore.dev>
References: <71402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71402#issuecomment-544201057
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, it's minor. My preference here is that if I have a derivation that uses symbiyosys and then decide to remove it, it doesn't require that I remember to also remove boolector, which I only included in the first place because I was using symbiyosys.
