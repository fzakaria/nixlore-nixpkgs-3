From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NewtonsoftJson: only build Newtonsoft.Json.csproj
Date: Sun, 09 Sep 2018 18:15:20 +0000
Message-ID: <46425.c419734318@nixpkgs.nixlore.dev>
In-Reply-To: <46425@nixpkgs.nixlore.dev>
References: <46425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46425#issuecomment-419734318
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, (*I'm deferring to your knowledge*)

@bobvanderlinden there was an aborted PR earlier, #44478, with commit c6323844e96af9932330f68293c66cc3c2de02e9 upgrading this package. Any comments? If this works, and the test suite passes, and dependencies are happy, it may be better to upgrade?

 * * *

EDIT: on 18.09, the same amount of success/breakage happens with that update, which imho is good (since the breakage on the other package is seemingly unrelated).
