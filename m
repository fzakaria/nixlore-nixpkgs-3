From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Wed, 24 Jul 2019 20:01:52 +0000
Message-ID: <65035.c514778628@nixpkgs.nixlore.dev>
In-Reply-To: <65035@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#issuecomment-514778628
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @smaret, thanks for your previous test. I've updated the PySparse build to a more recent version, which built for me on Darwin. Could you try again?

PR builds on Darwin for `python27`. I get an error while building `python37.tkinter` but that's most likely probably unrelated to this PR. Looks good to me.
