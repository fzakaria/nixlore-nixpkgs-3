From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Wed, 13 Feb 2019 21:14:41 +0000
Message-ID: <55658.c463374122@nixpkgs.nixlore.dev>
In-Reply-To: <55658@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#issuecomment-463374122
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed what you suggested.

I have a chicken and egg problem with running `parse-requirements.py` because I need the setup with the pythonPackages commit (and my current setup already runs on a custom branch).

Do you have a magic onliner (or few liners) that I can use to quickly generate the component-packages.nix ?
