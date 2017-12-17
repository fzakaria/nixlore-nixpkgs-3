From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: lock electron to 1.7.5
Date: Sun, 17 Dec 2017 17:22:29 +0000
Message-ID: <32765.c352271102@nixpkgs.nixlore.dev>
In-Reply-To: <32765@nixpkgs.nixlore.dev>
References: <32765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32765#issuecomment-352271102
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think downgrading tree-wide is the right way to go.

This is an issue only because we use pre-release version of Electron.
