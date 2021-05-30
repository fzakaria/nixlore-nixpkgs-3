From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds use C-specific flags during Fortran builds
Date: Sun, 30 May 2021 22:25:51 +0000
Message-ID: <27218.c851070546@nixpkgs.nixlore.dev>
In-Reply-To: <27218@nixpkgs.nixlore.dev>
References: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218#issuecomment-851070546
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shimuuar The format issue was seemingly resolved by f42aa7e1d7ac4fb1050b73b296912fa7c7b927c2. I only see errors with `-iframework`, but that's on Darwin.
