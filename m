From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic: Refactor and fix SHA
Date: Mon, 16 Mar 2015 11:47:05 +0000
Message-ID: <6820.c81601261@nixpkgs.nixlore.dev>
In-Reply-To: <6820@nixpkgs.nixlore.dev>
References: <6820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6820#issuecomment-81601261
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: Ah, sorry, I was the one suggesting him to use `fetchFromGitHub` without looking at this more closely. Actually, what has changed upstream was the tag name. So while `fetchFromGitHub` wouldn't have improved anything it would at least make it more readable IMO :-)
