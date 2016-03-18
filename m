From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: support Darwin & install docs/manpages
Date: Fri, 18 Mar 2016 17:59:56 +0000
Message-ID: <14005.c198472590@nixpkgs.nixlore.dev>
In-Reply-To: <14005@nixpkgs.nixlore.dev>
References: <14005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14005#issuecomment-198472590
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the travis build failed because the `install-doc` target wasn't there in libav v9.18. I'll take a look next chance I get.
