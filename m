From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 13:10:12 +0000
Message-ID: <31715.r77106323@nixpkgs.nixlore.dev>
In-Reply-To: <31715@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#pullrequestreview-77106323
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you add tests (`lib/tests/misc.nix`) for all changed functions? I’m not sure all examples are working as they should in the current implementation.
