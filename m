From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.mkMerge composes in reverse order
Date: Tue, 09 Jun 2020 10:19:26 +0000
Message-ID: <56449.c641192458@nixpkgs.nixlore.dev>
In-Reply-To: <56449@nixpkgs.nixlore.dev>
References: <56449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56449#issuecomment-641192458
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is still relevant.
However this issue is not directly caused by `mkMerge`. But by a strange `reverseList` call inside `lib/modules.nix`. See this issue: https://github.com/NixOS/nixpkgs/issues/56519
