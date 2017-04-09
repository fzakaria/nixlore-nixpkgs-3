From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsbabel: fix darwin build
Date: Sun, 09 Apr 2017 06:55:16 +0000
Message-ID: <23572.c292768225@nixpkgs.nixlore.dev>
In-Reply-To: <23572@nixpkgs.nixlore.dev>
References: <23572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23572#issuecomment-292768225
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you disable that one test? There's a precedent of just removing or commenting out that line in the test file with a patch. Alternatively, just set "doCheck" to ```!stdenv.isDarwin```.
