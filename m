From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next
Date: Mon, 13 Aug 2018 14:24:55 +0000
Message-ID: <44867.c412536276@nixpkgs.nixlore.dev>
In-Reply-To: <44867@nixpkgs.nixlore.dev>
References: <44867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44867#issuecomment-412536276
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For qt3 fixing `mk` doesn't seem to be sufficient, the build doesn't seem to detect buildInputs properly. qt-3 isn't not used much, so I'd say it's probably best to just revert the qt-3 specific changes from eeb9837beba38e0f5c5e26357e478f74a7f6bc7c. qt3/qt48/qt48Full really should've been built before merging.

Edit: referenced the wrong commit
