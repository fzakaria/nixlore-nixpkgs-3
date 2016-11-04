From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mezzanine: fixes #19989
Date: Fri, 04 Nov 2016 13:42:02 +0000
Message-ID: <20152.c258433929@nixpkgs.nixlore.dev>
In-Reply-To: <20152@nixpkgs.nixlore.dev>
References: <20152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20152#issuecomment-258433929
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfectly, it works: it has the same behaviour for `python35`, `python34` and `python33`. Yes, it is better to override `self` instead of each package.
