From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 24 Mar 2020 09:47:28 +0000
Message-ID: <82264.c603136840@nixpkgs.nixlore.dev>
In-Reply-To: <82264@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#issuecomment-603136840
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`@Q` escapes a string for safe interpolation into a bash command.

I'm confused by the ‘not a best practice’ comment.  Surely it's actually a sensible default to respect the options the project specifies it should be built with, and only override them if explicitly requested?  Maybe I'm missing something philosophical here.
