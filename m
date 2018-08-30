From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: use python3Packages
Date: Thu, 30 Aug 2018 15:32:44 +0000
Message-ID: <45789.c417362799@nixpkgs.nixlore.dev>
In-Reply-To: <45789@nixpkgs.nixlore.dev>
References: <45789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45789#issuecomment-417362799
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switching to Python 3 has the potential to break deployments because buildbot's configuration files are written in Python. That was why I tried to make the Python version configurable.

These configuration files are typically quite small and trivial, I suppose?
