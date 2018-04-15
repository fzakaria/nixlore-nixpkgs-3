From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Sun, 15 Apr 2018 13:22:46 +0000
Message-ID: <38957.c381406251@nixpkgs.nixlore.dev>
In-Reply-To: <38957@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#issuecomment-381406251
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lm_sensors` isn't x86 only, so this one probably neither.
You can set `platforms = platforms.linux` however.
