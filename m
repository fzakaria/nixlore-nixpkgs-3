From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Thu, 22 Nov 2018 07:34:55 +0000
Message-ID: <50851.c440938519@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440938519
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(only trusted users can invoke the bot :) )
The previous aarch64 failure was not with mindforger but with qtwebkit it seems.. which is supposed to be multi-arch. Let's retry once, then we'll decide whether to restrict supported platforms.

@GrahamcOfBorg build mindforger
