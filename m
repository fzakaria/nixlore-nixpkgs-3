From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add makeWrapperArgs argument to buildPythonPackage
Date: Sun, 24 May 2015 04:46:07 +0000
Message-ID: <7936.c104978752@nixpkgs.nixlore.dev>
In-Reply-To: <7936@nixpkgs.nixlore.dev>
References: <7936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7936#issuecomment-104978752
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I can separate into two PRs. I'm not sure I love the `pythonWrapperArgs` idea because it relies on the specific way the `makeWrapper` function works, as opposed to being more high-level. Also, `makeWrapper` is another undocumented function.
