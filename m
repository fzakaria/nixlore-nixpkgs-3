From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmtouch: 1.0.2 -> 1.1.0
Date: Sat, 27 Aug 2016 19:38:45 +0000
Message-ID: <17884.c242936648@nixpkgs.nixlore.dev>
In-Reply-To: <17884@nixpkgs.nixlore.dev>
References: <17884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17884#issuecomment-242936648
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garrison Thank you. LGTM. 

`nox` is typically run within your checkout. I don't think it's described very well anywhere, unfortunately. These days, travis is able to run `nox` fairly reliably and provides at least some protection against broken revdeps. I guess you'll have to use your own judgement as to the amount of breakage that may result from your update and whether running `nox review` locally is worth the cycles (it's incredibly slow, in my experience).
