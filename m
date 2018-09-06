From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: init at 2.2.2
Date: Thu, 06 Sep 2018 05:15:02 +0000
Message-ID: <45557.c418967141@nixpkgs.nixlore.dev>
In-Reply-To: <45557@nixpkgs.nixlore.dev>
References: <45557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45557#issuecomment-418967141
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be seen by the linked issue https://github.com/jonashaag/bjoern/issues/140

There are only 2 automated tests, one of them doesn't work since I tried. And both are just scripts.

Both scripts involve binding to localhost 127.0.0.1. Is this OK for running tests? I suppose if the build is happening in a "container" namespace, I'm not sure if the network itself is namespaced as well.
