From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add agda-pkg
Date: Fri, 15 May 2020 15:43:23 +0000
Message-ID: <87897.c629324650@nixpkgs.nixlore.dev>
In-Reply-To: <87897@nixpkgs.nixlore.dev>
References: <87897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87897#issuecomment-629324650
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we would use a script that updates the agda packages using package-index,

Fair enough, and never use `apkg` directly?

> though this will generate a load of broken packages at the moment

True. We can then open upstream issues and hope they'll get resolved eventually
