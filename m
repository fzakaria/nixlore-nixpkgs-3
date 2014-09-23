From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Update to 32.0.2.
Date: Tue, 23 Sep 2014 07:11:21 +0000
Message-ID: <4219.c56483247@nixpkgs.nixlore.dev>
In-Reply-To: <4219@nixpkgs.nixlore.dev>
References: <4219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4219#issuecomment-56483247
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error is unrelated.  mozplugger doesn't build at a commit before the pull request either, for the same reason.

My guess is that the site removed the source because our version is very old.  (They list seven versions available for download, all of which are newer.)

Should we just mark it as broken?  I don't know enough about mozplugger to test it, and it doesn't have a maintainer listed.
