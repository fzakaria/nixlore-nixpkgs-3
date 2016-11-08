From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Tue, 08 Nov 2016 17:10:22 +0000
Message-ID: <20197.c259197388@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-259197388
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've deinstalled kate-16.08 and then the NM widget works. When kate-16.08 is reinstalled, the NM widget is broken again.
Somehow installing kate-16.08 exposes a path for 'old' qml files to the environment which is then picked up by plasma.
If kate would also depend on frameworks 5.26, things would be fine.
