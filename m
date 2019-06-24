From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport "Improve composability of mkShell" to release-19.03
Date: Mon, 24 Jun 2019 10:48:24 +0000
Message-ID: <63718.c504958878@nixpkgs.nixlore.dev>
In-Reply-To: <63718@nixpkgs.nixlore.dev>
References: <63718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63718#issuecomment-504958878
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that this kind of change is suitable for backporting since there is a risk that it introduces a regression. The stable branch is for bug fixes, not new features.
