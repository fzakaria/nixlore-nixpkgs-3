From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: clean up and modernise
Date: Tue, 22 Dec 2026 00:44:53 +0000
Message-ID: <603079.c7932057188@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079#issuecomment-7932057188
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a test suite OBS has which would catch this next time? If so, that should be added to the package in addition to expanding our `passthru.tests` with basic smoke tests.

There's not an existing test suite which checks all the available flags, its kind of a manual process
