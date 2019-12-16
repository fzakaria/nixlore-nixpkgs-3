From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: init at 77.0.3865.105
Date: Mon, 16 Dec 2019 18:32:08 +0000
Message-ID: <52352.c566184742@nixpkgs.nixlore.dev>
In-Reply-To: <52352@nixpkgs.nixlore.dev>
References: <52352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52352#issuecomment-566184742
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is different to the crosvm expression in the Spectrum tree, because
that one has improvements that depend on #74862 and #74863, as well as
the shared updater for Chromium OS packages I haven't tried to upstream
yet.

This is fine to merge as is, I think.  It's slightly out of date now,
but it updates all the time, so let's just merge it anyway.  Otherwise
by the time we came round to it again after updating it would need to be
updated again anyway.
