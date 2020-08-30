From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sun, 30 Aug 2020 11:23:52 +0000
Message-ID: <83321.c683408640@nixpkgs.nixlore.dev>
In-Reply-To: <83321@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#issuecomment-683408640
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some changes lined up regarding this (https://github.com/FRidh/nixpkgs/pull/new/makewrapperargshook), but most importantly now, this PR breaks `python3.tests`. Every interpreter has a `tests` attribute containing some environment tests.
