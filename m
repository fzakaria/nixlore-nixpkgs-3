From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: init
Date: Mon, 08 Apr 2019 18:08:08 +0000
Message-ID: <59173.c480942256@nixpkgs.nixlore.dev>
In-Reply-To: <59173@nixpkgs.nixlore.dev>
References: <59173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59173#issuecomment-480942256
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin.cctools contains otool. I think it makes sense to wrap it. We can definitely get it to work on linux.
