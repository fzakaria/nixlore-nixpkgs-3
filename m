From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Sun, 27 Mar 2016 02:02:30 +0000
Message-ID: <14237.c201971416@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#issuecomment-201971416
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed all of @joachifm's comments except the request to comment why `google-app-engine-python-sdk` doesn't use `buildPythonApplication`. I'm not sure how to answer this question, because I can't figure out why one _would_ consider using `buildPythonApplication` to create these scripts.

I suppose I could create a `setup.py` for this, but it seems backwards to introduce setuptools into a project that doesn't use it?
