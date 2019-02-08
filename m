From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.assimulo: init at 3.0 [WIP] [Help needed]
Date: Fri, 08 Feb 2019 09:57:00 +0000
Message-ID: <55408.c461749835@nixpkgs.nixlore.dev>
In-Reply-To: <55408@nixpkgs.nixlore.dev>
References: <55408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55408#issuecomment-461749835
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the tests by explicitly going into the correct tests directory and running nosetests there.

This is now building ok and nox review passes. Ready for review and merging. FYI, @FRidh
