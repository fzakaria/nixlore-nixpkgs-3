From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add curlOpts to fetchurl
Date: Thu, 16 May 2013 08:21:56 +0000
Message-ID: <535.c17987818@nixpkgs.nixlore.dev>
In-Reply-To: <535@nixpkgs.nixlore.dev>
References: <535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535#issuecomment-17987818
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the instructions, I'll look into the requireFile solution now and have another pull request sent as soon as I have something that works.

About the current pull request: can we push the curlOpts change only?  (I changed my comment commits to only include that.)

I think this would be a useful addition in general, even if we don't apply now for the JDK situation.  I use nixpkgs in private deployments too and sooner or later I'll need to have this capability, for example to supply my own cookie or username:password for a private deployment for accessing my own files automatically through nixpkgs.
