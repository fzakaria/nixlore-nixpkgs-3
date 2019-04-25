From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: every firefox build gets its own profile by default (FF67+)
Date: Thu, 25 Apr 2019 19:05:16 +0000
Message-ID: <58923.c486799686@nixpkgs.nixlore.dev>
In-Reply-To: <58923@nixpkgs.nixlore.dev>
References: <58923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58923#issuecomment-486799686
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not explicit above, but the workaround is:

1. If you see "this firefox uses a fresh profile"... quit
2. Start firefox profile manager with `firefox -P`
3. select an older profile and "use as default profile"
4. continue as normal until the next update
