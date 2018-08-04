From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk fail (heap size error)
Date: Sat, 04 Aug 2018 08:06:09 +0000
Message-ID: <44354.c410432572@nixpkgs.nixlore.dev>
In-Reply-To: <44354@nixpkgs.nixlore.dev>
References: <44354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44354#issuecomment-410432572
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: evals seem to succeed occasionally (2 in the last 3 days - but they run every 4 hrs), likely depends on the machine running them. Unfortunately Hydra only shows the last evaluation's errors, I can't find stats on how many evals failed and why.

It does look like our repo has reached a critical size.
