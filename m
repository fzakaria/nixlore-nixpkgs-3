From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: wrapper's LD_LIBRARY_PATH leaks into every command Claude Code runs and breaks programs built against an older glibc
Date: Fri, 18 Dec 2026 09:53:14 +0000
Message-ID: <583171.c7836840384@nixpkgs.nixlore.dev>
In-Reply-To: <583171@nixpkgs.nixlore.dev>
References: <583171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583171#issuecomment-7836840384
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also hitting this. This is a real problem we should fix.
