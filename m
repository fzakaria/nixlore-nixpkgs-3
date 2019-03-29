From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Fri, 29 Mar 2019 22:40:41 +0000
Message-ID: <58195.c478170561@nixpkgs.nixlore.dev>
In-Reply-To: <58195@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#issuecomment-478170561
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus I wonder, is there any reason why our firefox-wrapper does not clone the content of the firefox directory and wrap the copied binary, in which case you can easily place the `mozilla.cfg` file and `distribution/policies.json` at the top-level of the firefox install directory.

That's essentially what the original pull request did (#57554). Actually it used symlinks mostly instead of copying.
