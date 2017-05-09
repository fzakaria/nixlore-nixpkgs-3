From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Tue, 09 May 2017 10:15:23 +0000
Message-ID: <25610.c300121998@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-300121998
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Yeah, `fusermount` has a wrapper which needs to be called instead of the standard binary :)  
Sorry, what do you mean I need a `keybase service`? These commits provide a `kbfs` service purely for running the Keybase Filesystem as a user service - for use with Keybase clients.
