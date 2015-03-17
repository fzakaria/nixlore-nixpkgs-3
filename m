From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] New packages: Prometheus monitoring system
Date: Tue, 17 Mar 2015 00:24:29 +0000
Message-ID: <6408.c82004040@nixpkgs.nixlore.dev>
In-Reply-To: <6408@nixpkgs.nixlore.dev>
References: <6408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6408#issuecomment-82004040
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be good to go now.

One thing I wasn't sure about: with the migration from code.google.com to github.com, there are now two distinct locations for the protobuf library, and various things are probably going to depend on both of them for a while during the transition.  Is there a better way of handling that transition than adding a second instance of the package for the alternate namespace?
