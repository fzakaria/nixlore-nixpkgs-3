From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Wed, 31 Oct 2018 17:23:33 +0000
Message-ID: <46760.c434775341@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#issuecomment-434775341
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the build for x86_64-linux succeeded now I would assume the parallel build is non-deterministic (some internal dependencies not properly specified). The obvious solution is to disable parallel building.
