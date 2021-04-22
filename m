From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyLoad package dependencies are not
Date: Thu, 22 Apr 2021 06:18:16 +0000
Message-ID: <31751.c824571016@nixpkgs.nixlore.dev>
In-Reply-To: <31751@nixpkgs.nixlore.dev>
References: <31751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31751#issuecomment-824571016
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `pyload` as packaged here is no longer maintained and is Python 2.x only. The developers have since published [`pyload-ng` ](https://pypi.org/project/pyload-ng/), which would likely be what to package if someone is interested in this functionality today. If so I'd recommend opening a new packaging request issue.
