From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove newline in PS1
Date: Fri, 13 Sep 2019 10:10:49 +0000
Message-ID: <68599.c531181513@nixpkgs.nixlore.dev>
In-Reply-To: <68599@nixpkgs.nixlore.dev>
References: <68599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68599#issuecomment-531181513
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1, though it's a purely personal preference so I won't insist if this is widely supported.

EDIT: there _is_ a reason to have it, which is that commands that don't terminate their output with a newline don't mess up the prompt.
