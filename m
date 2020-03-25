From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Wed, 25 Mar 2020 15:18:14 +0000
Message-ID: <82939.c603900300@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-603900300
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Hmm.. Or does the symlinking actually work? belcard and liblinphone are build inputs so maybe they are installed only when building but not if you download binary from nix cache? Then, symlinking wouldn't work because those packages aren't in nix store..

Symlinking is considered a reference/runtime dependency. Also, the shared library are runtime dependencies anyway.
