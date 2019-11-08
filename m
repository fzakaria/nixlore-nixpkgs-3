From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 08 Nov 2019 18:09:41 +0000
Message-ID: <70389.c551932765@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#issuecomment-551932765
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the evaluation has failed because of https://github.com/NixOS/nixpkgs/commit/a3a782ec5f7c5515cb0faecf4c09d0eb14888f50 I wonder why I haven't chose it in the first place.

Rebased to master and fixed evaluation.
