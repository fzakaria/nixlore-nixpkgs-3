From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 05 Mar 2017 10:21:58 +0000
Message-ID: <23445.c284218586@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#issuecomment-284218586
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, unless the sdk includes importable modules (i.e., its a library itself) you might want to use `pythonEnv = python.withPackages(ps: dependencies)` here.
