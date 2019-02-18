From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Mon, 18 Feb 2019 13:39:01 +0000
Message-ID: <55945.c464734568@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-464734568
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the failing machine -- yes.  Just tried it again.

The failure seems to be related to `pycurl`: there is a message about "unpacking pycurl", then a lot of build and test output, which ends with a failure.  (By the way, I do not remember seeing that much output when upgrading the other machine recently, but maybe i did not pay attention.)
