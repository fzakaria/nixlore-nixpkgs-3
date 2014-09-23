From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmplayer fails to build on Hydra
Date: Tue, 23 Sep 2014 08:39:09 +0000
Message-ID: <4220.c56490205@nixpkgs.nixlore.dev>
In-Reply-To: <4220@nixpkgs.nixlore.dev>
References: <4220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4220#issuecomment-56490205
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read through logs and checked local env, but can't really get what's going on -- why would "python" be missing in Hydra's env and exist in local --pure shell? I don't have any means for testing on Hydra as far as I understood, but if using something like "python2" would fix this, I would love to get an explanation. Other than that, I have no ideas for now.
Also @Fuuzetsu -- thanks for briefing on Hydra and monitor!
