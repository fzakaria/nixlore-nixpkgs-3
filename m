From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-frameworks.extra-cmake-modules: allow for unset qtPluginPrefix
Date: Mon, 02 Dec 2019 01:27:37 +0000
Message-ID: <73903.c560188719@nixpkgs.nixlore.dev>
In-Reply-To: <73903@nixpkgs.nixlore.dev>
References: <73903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73903#issuecomment-560188719
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel this was specifically in regards to the fcitix package, I just saw that it was failing on hydra and this was the appropriate fix after `set -u` is now set globally
