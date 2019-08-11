From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: castxml cannot find stddef.h under nix-shell
Date: Sun, 11 Aug 2019 19:34:14 +0000
Message-ID: <66456.c520254173@nixpkgs.nixlore.dev>
In-Reply-To: <66456@nixpkgs.nixlore.dev>
References: <66456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66456#issuecomment-520254173
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely a bug in CastXML package. According to `CMakeLists.txt` should install `stddef.h`, see these lines:
https://github.com/CastXML/CastXML/blob/67e01959e94c8579e339c0d3f7acbed658950383/CMakeLists.txt#L165-L173
