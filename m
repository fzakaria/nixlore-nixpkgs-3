From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskrsync: add ssh to PATH
Date: Wed, 28 Mar 2018 10:22:04 +0000
Message-ID: <37969.c376837135@nixpkgs.nixlore.dev>
In-Reply-To: <37969@nixpkgs.nixlore.dev>
References: <37969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37969#issuecomment-376837135
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok! In that case, is `preFixup` wrapping in some way better than just adding `openssh` to `propagatedBuildInputs`? In my opinion, `propagatedBuildInputs` is easier to understand and maintain, but is it worse in some sense in this case?
