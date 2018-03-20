From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qscintilla: 2.9.4 -> 2.10.3
Date: Tue, 20 Mar 2018 12:36:29 +0000
Message-ID: <37330.c374581849@nixpkgs.nixlore.dev>
In-Reply-To: <37330@nixpkgs.nixlore.dev>
References: <37330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37330#issuecomment-374581849
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please fix the darwin build? The change should be to just add the macextras dependency.

https://github.com/NixOS/nixpkgs/pull/36902/commits/b4bd7a54fbe66308f7b19d06722e5ee9a6d66ff6
