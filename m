From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android and related cross fixes
Date: Fri, 22 Feb 2019 22:42:36 +0000
Message-ID: <56197.c466574003@nixpkgs.nixlore.dev>
In-Reply-To: <56197@nixpkgs.nixlore.dev>
References: <56197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56197#issuecomment-466574003
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It probably would work, but I think the stuff we do with `-march` flags (which was made generic) is still good, as I'm not sure the triple can control all that.

Could we do that for all gcc toolchains then? I think making it consistent is best for things like this.
