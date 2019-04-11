From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Script created by writeScript run at build time
Date: Thu, 11 Apr 2019 12:05:41 +0000
Message-ID: <59299.c482086988@nixpkgs.nixlore.dev>
In-Reply-To: <59299@nixpkgs.nixlore.dev>
References: <59299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59299#issuecomment-482086988
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. Ok, that's `writeScriptBin`! Perhaps the example is incorrect then for `writeScript`? `Writes my-file to /nix/store/<store path>/bin/my-file and makes executable`
