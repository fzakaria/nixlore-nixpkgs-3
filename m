From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run setup.py; getting "Permission denied" error
Date: Mon, 30 Mar 2015 19:59:57 +0000
Message-ID: <7088.c87810093@nixpkgs.nixlore.dev>
In-Reply-To: <7088@nixpkgs.nixlore.dev>
References: <7088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7088#issuecomment-87810093
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's redundant in the sense that it's not required for getting a working shell environment. I don't know what `buildPythonPackage` does with `version`, but it's normally just used as a suffix for `name`.
