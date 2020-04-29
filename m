From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt does not compile on i686
Date: Wed, 29 Apr 2020 05:38:51 +0000
Message-ID: <85622.c621001287@nixpkgs.nixlore.dev>
In-Reply-To: <85622@nixpkgs.nixlore.dev>
References: <85622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85622#issuecomment-621001287
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing something similar for 32-bit arm on recent master (f5ddad7d5eec46c4bb9a70c13be283483eccd85b) , ([build log][]). Do we need to make a version of #85945 for `armv7l`?

[build log]: https://gist.github.com/thefloweringash/95ce12f5c43cad312f0069fc08e6b1bf
