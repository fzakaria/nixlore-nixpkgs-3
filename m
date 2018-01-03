From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.4.1 -> 3.5.0
Date: Wed, 03 Jan 2018 18:17:07 +0000
Message-ID: <33367.c355085435@nixpkgs.nixlore.dev>
In-Reply-To: <33367@nixpkgs.nixlore.dev>
References: <33367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33367#issuecomment-355085435
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you may as well write `python.withPackages(ps: with ps; [ platformio ])` instead of the current dependencies.
