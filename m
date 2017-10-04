From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Wed, 04 Oct 2017 15:57:47 +0000
Message-ID: <27340.c334203742@nixpkgs.nixlore.dev>
In-Reply-To: <27340@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#issuecomment-334203742
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting a comment here that I had before in my custom config file:

> Note: If the /var/lib/glusterd/secure-access thing breaks in the future and we get
> 
> `error:1408F10B:SSL routines:SSL3_GET_RECORD:wrong version number`
>
> in the server log, then that means that nixpkgs has switched the prefix `localstatedir=/var` to something different; the `secure-access` file must be under that prefix.

Just in case somebody needs to google that error message in the future.
