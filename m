From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 21:43:36 +0000
Message-ID: <45679.c416378777@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416378777
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the `--without-python` flag that you're using doesn't exist, so this is still unlikely to work.
(btw, not everyone can trigger builds)
@GrahamcOfBorg build boost162
