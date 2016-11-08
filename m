From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Tue, 08 Nov 2016 17:14:24 +0000
Message-ID: <20197.c259198488@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-259198488
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somehow installing kate-16.08 exposes a path for 'old' qml files to the environment which is then picked up by plasma.
> If kate would also depend on frameworks 5.26, things would be fine.

Kate must depend on Frameworks 5.26 because there is no other version available. Could you point out which QML file is propagated to the user environment? Kate should only be providing binaries and `.desktop` files (for the menu).
