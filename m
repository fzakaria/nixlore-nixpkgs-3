From: "doshitan" <doshitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap: 1.0.35 -> 1.0.36.1 and use upstream bash completion scripts
Date: Fri, 21 Aug 2015 17:00:14 +0000
Message-ID: <9387.c133494530@nixpkgs.nixlore.dev>
In-Reply-To: <9387@nixpkgs.nixlore.dev>
References: <9387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9387#issuecomment-133494530
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.0.36.1 is just a build fix for Mac OS X (otherwise identical to 1.0.36), which isn't a supported platform listed in our tarsnap package, but might as well package it to make life easier for enterprising Mac users.
