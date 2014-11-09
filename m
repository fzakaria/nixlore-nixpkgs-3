From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Pleasant ruby
Date: Sun, 09 Nov 2014 21:11:19 +0000
Message-ID: <4677.c62319854@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677#issuecomment-62319854
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that I'd like to do, either as part of this PR or another, is enable curses integration by default. I don't think the savings in the default closure size really makes up for the annoyance of needing to override `cursesSupport = true` everywhere one wants to use ruby in a CLI setting. I could be convinced otherwise, I suppose.
