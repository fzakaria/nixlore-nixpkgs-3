From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Mon, 26 Aug 2019 10:55:23 +0000
Message-ID: <63103.c524815612@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#issuecomment-524815612
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a little look at the changes, I wonder if while doing this it is worth changing things from `x.source = pkgs.writetext y z` to `x.text = z`
