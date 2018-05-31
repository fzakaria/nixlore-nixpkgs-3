From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking frameworks on macOS fails in sandboxed mode
Date: Thu, 31 May 2018 22:17:49 +0000
Message-ID: <41099.c393698840@nixpkgs.nixlore.dev>
In-Reply-To: <41099@nixpkgs.nixlore.dev>
References: <41099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-393698840
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing like user namespaces available in darwin, I don't think there's anything we could use to do that. The ofborg error is indeed something different, not sure what that's about, but it could be something intermittent like the machine being out of disk space, etc.
