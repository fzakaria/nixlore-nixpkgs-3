From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WideVine is missing even though it's enabled
Date: Wed, 10 Feb 2016 23:20:28 +0000
Message-ID: <12840.c182632145@nixpkgs.nixlore.dev>
In-Reply-To: <12840@nixpkgs.nixlore.dev>
References: <12840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12840#issuecomment-182632145
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though the shell quotes are looking weird that's unfortunately intentional because we need to pass it to `makeWrapper`, what do you get in the actual wrapper? (`cat "$(command -v chromium)"`)

Also, which version of `<nixpkgs>` are you running?
