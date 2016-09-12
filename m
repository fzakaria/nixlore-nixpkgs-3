From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandb: fix apropos
Date: Mon, 12 Sep 2016 14:04:26 +0000
Message-ID: <18521.c246357321@nixpkgs.nixlore.dev>
In-Reply-To: <18521@nixpkgs.nixlore.dev>
References: <18521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18521#issuecomment-246357321
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg that will only solve the system database. the user database needs _~/.manpath_. see https://github.com/NixOS/nixpkgs/issues/14472.

Regardless, this PR will need to be merged first either way. No?
