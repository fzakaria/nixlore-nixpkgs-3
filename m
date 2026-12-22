From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: clean up and modernise
Date: Tue, 22 Dec 2026 00:18:09 +0000
Message-ID: <603079.c7931438802@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079#issuecomment-7931438802
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well shit, I was bound to make a mistake like this eventually. My sincerest apologies, I'll get it fixed asap

Is there a test suite OBS has which would catch this next time? If so, that should be added to the package in addition to expanding our `passthru.tests` with basic smoke tests.
