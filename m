From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.importify broken
Date: Tue, 01 Dec 2020 08:29:58 +0000
Message-ID: <41751.c736309131@nixpkgs.nixlore.dev>
In-Reply-To: <41751@nixpkgs.nixlore.dev>
References: <41751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41751#issuecomment-736309131
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the way to fix these things is to create a manually written package overriding the auto-generated one to disable tests.
