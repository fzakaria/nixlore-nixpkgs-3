From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Watchman on OS X doesn't build with FSEvents
Date: Thu, 31 Mar 2016 07:18:55 +0000
Message-ID: <14309.c203793283@nixpkgs.nixlore.dev>
In-Reply-To: <14309@nixpkgs.nixlore.dev>
References: <14309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14309#issuecomment-203793283
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're still using the 10.9 headers for CF which is at v855.17. It looks like it needs to be above 1070. That could be why it's not working. You could try forcing it to use the "CF_new" attribute although that might still be broken.
