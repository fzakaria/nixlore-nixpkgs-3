From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: support macOS
Date: Sat, 27 Apr 2019 19:20:18 +0000
Message-ID: <59846.c487312571@nixpkgs.nixlore.dev>
In-Reply-To: <59846@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846#issuecomment-487312571
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches to disable tests might require more work to maintain. Do you think we could do it cleaner with just `substituteInPlace`?
