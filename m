From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: patch pipenv to point to python that has virtualenv
Date: Wed, 23 Oct 2019 10:38:50 +0000
Message-ID: <71800.c545381893@nixpkgs.nixlore.dev>
In-Reply-To: <71800@nixpkgs.nixlore.dev>
References: <71800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71800#issuecomment-545381893
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could also be fixed by creating a `python.withPackages` with all runtimeDeps, and then patching the shebangs to point to that Python version.
