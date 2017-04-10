From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Mon, 10 Apr 2017 20:46:25 +0000
Message-ID: <19468.c293073716@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-293073716
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeaye you can patch the build to apply paxmark to the offending binary or just disable per-executable PaX outright if it's a problem for you.
