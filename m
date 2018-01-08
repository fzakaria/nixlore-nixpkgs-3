From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brotlipy not building
Date: Mon, 08 Jan 2018 13:41:36 +0000
Message-ID: <33604.c355969135@nixpkgs.nixlore.dev>
In-Reply-To: <33604@nixpkgs.nixlore.dev>
References: <33604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33604#issuecomment-355969135
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's `httpbin` (`python2Packages.httpbin`) that doesn't build, apparently due to a missing dep on brotlipy?
  
EDIT: rabbit hole of dependencies-- will either submit a PR fixing or reverting the upgrade soon.
