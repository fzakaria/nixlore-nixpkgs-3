From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc-wrapper: Correctly handle response files.
Date: Mon, 18 Aug 2014 21:06:39 +0000
Message-ID: <3654.c52555203@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654#issuecomment-52555203
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: I guess it was originally introduced because of that, but build systems such as ninja and cmake use it for example when arguments get too long.
