From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: add module
Date: Sat, 15 Apr 2017 12:49:14 +0000
Message-ID: <24928.c294291330@nixpkgs.nixlore.dev>
In-Reply-To: <24928@nixpkgs.nixlore.dev>
References: <24928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24928#issuecomment-294291330
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!~, at a minimum there should be docs on the enable flag indicating it probably needs calibration via `powertop --calibrate`. We shouldn't do that automatically, I think, as it can make the computer appear broken for a while :)~
