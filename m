From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mono needs mprotect disabled when pax is enabled
Date: Tue, 17 Jan 2017 22:44:14 +0000
Message-ID: <21944.c273324743@nixpkgs.nixlore.dev>
In-Reply-To: <21944@nixpkgs.nixlore.dev>
References: <21944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21944#issuecomment-273324743
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, I am newish to pax so I appreciate the clarification.

By patching the software do you mean there is something we can do for example in the sonar (or any other mono app) package, or is this something that should be handled by the upstream developers of the application?

Would mono's ahead of time compile perhaps obviate this as it would no longer need to be interpreted by the mono executable? if so perhaps we could do that to resolve this without upstream changes to the software.
