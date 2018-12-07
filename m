From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaapi-intel: added missing library libXfixes for x11
Date: Fri, 07 Dec 2018 22:40:46 +0000
Message-ID: <51676.c445387926@nixpkgs.nixlore.dev>
In-Reply-To: <51676@nixpkgs.nixlore.dev>
References: <51676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51676#issuecomment-445387926
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where is libXfixes exactly required?  The resulting output is not linked against libXfixes. configure detects x11 support without it.
