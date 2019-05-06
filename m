From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Mon, 06 May 2019 16:10:06 +0000
Message-ID: <60539.c489678016@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-489678016
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. that's strange. This PR only adds tests on linux platform and updates `solc` version. Also Grahamcofborg builds fine on darwin before.

Maybe the first thing we should do is to ask @GrahamcOfBorg to perform build on Darwin to confirm the issue? As I don't have MacOS to test it.
