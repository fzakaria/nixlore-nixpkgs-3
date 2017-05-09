From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Tue, 09 May 2017 10:04:12 +0000
Message-ID: <25610.c300119640@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-300119640
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh, the trick was ```/run/wrappers``` in the path - I had pkgs.fuse which doesn't work.
