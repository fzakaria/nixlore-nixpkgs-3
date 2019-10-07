From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quast: init at 5.0.2
Date: Mon, 07 Oct 2019 06:45:48 +0000
Message-ID: <70401.c538861304@nixpkgs.nixlore.dev>
In-Reply-To: <70401@nixpkgs.nixlore.dev>
References: <70401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70401#issuecomment-538861304
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of this python application is a bit out of standards and it's been a bit hard to package. Tests are disabled because they need a set of data to be downloaded first, so we must run it by hand. Running tests by hand works, despite some "non-fatal" errors 
I'm going to check if we can easyly change from quast.py to quast...
