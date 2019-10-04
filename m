From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: add pager to environment
Date: Fri, 04 Oct 2019 18:27:28 +0000
Message-ID: <70412.c538510894@nixpkgs.nixlore.dev>
In-Reply-To: <70412@nixpkgs.nixlore.dev>
References: <70412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70412#issuecomment-538510894
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval still fails since ofBorg tries to eval master first. But should be fixed by reverting https://github.com/NixOS/nixpkgs/commit/3a12434b93f0360e924621be590675dabc5977cf.
