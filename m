From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Plasma NixOS tests
Date: Fri, 22 Nov 2019 14:28:05 +0000
Message-ID: <73876.r321579658@nixpkgs.nixlore.dev>
In-Reply-To: <73876@nixpkgs.nixlore.dev>
References: <73876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73876#pullrequestreview-321579658
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://phabricator.kde.org/D22688 says qt4 was removed there entirely.
Can we remove all withQt4 options, and the `? null` for the function arguments?
