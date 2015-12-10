From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If you call wrapProgram twice on the same program, it breaks
Date: Thu, 10 Dec 2015 10:01:15 +0000
Message-ID: <11586.c163562064@nixpkgs.nixlore.dev>
In-Reply-To: <11586@nixpkgs.nixlore.dev>
References: <11586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11586#issuecomment-163562064
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python uses dual wrappers sometimes (which should be refactored), but it works. I remember it's an OSX issue.
