From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnxlink: init at 2026.9.0, with its python dependencies
Date: Sun, 13 Dec 2026 22:05:42 +0000
Message-ID: <570735.c7681303911@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735#issuecomment-7681303911
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213220542.ZMlstl6rLJ1J6NXZAOFU9r8Q75bFiJ94EaiQfw8bNro@z>

I agree the PRs are related, but we really try to scope changes as much as possible, and I think that in this case, it would be quite natural.
For instance there are a few package additions and changes that are fully independent and that should go in different PRs (`nvitop`, `nvsmi`, `pyamdgpuinfo`). The `dbus-*` ones can go together.
Sorry for being annoying, but I have to review a lot of PRs every day and the more scoped and precise each one of them is, the easiest and faster it is to review.

I hope you can understand, thanks a lot!
