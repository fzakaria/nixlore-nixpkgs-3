From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.sentry-sdk: Fix tests
Date: Fri, 20 Sep 2019 12:23:52 +0000
Message-ID: <69142.c533531158@nixpkgs.nixlore.dev>
In-Reply-To: <69142@nixpkgs.nixlore.dev>
References: <69142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69142#issuecomment-533531158
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't checkInputs be better than buildInputs if these are only required for the checkPhase?
