From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qiskit: 0.18.2 -> 0.19.1
Date: Tue, 12 May 2020 13:04:15 +0000
Message-ID: <87631.c627329700@nixpkgs.nixlore.dev>
In-Reply-To: <87631@nixpkgs.nixlore.dev>
References: <87631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87631#issuecomment-627329700
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will also update dependency pythonPackages.pylatexenc, just released a new version.

EDIT: ``python38Packages.qiskit-ibmq-provider`` is broken b/c upstream ``python38Packages.aiohttp`` is disabled on python38. Not sure why it's reported this way.
