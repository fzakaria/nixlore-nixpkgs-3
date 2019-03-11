From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Mon, 11 Mar 2019 20:02:42 +0000
Message-ID: <55711.c471701240@nixpkgs.nixlore.dev>
In-Reply-To: <55711@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#issuecomment-471701240
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to get the sandbox working on Darwin 🎉

The download error was caused by an automatic update of the `astropy-helpers` module during the setup. I've patched the `setup.cfg` to fix it. The build log looks good now.
