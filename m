From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xapian: Remove 1.0, Upgrade 1.2, and pin bindings to php 5.6
Date: Fri, 01 Apr 2016 00:15:03 +0000
Message-ID: <14350.c204183741@nixpkgs.nixlore.dev>
In-Reply-To: <14350@nixpkgs.nixlore.dev>
References: <14350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14350#issuecomment-204183741
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Yeah, so I disabled the PHP bindings and that was fine. Then, in the rebuild other packages were failing to build. I'm thinking I'll keep my php70 PR open and get the changes to all build correctly, and then can separate them into separate PRs if that is ultimately desired. Does that sound OK?
