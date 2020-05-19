From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: `steamlink`
Date: Tue, 19 May 2020 15:52:36 +0000
Message-ID: <77026.c630911997@nixpkgs.nixlore.dev>
In-Reply-To: <77026@nixpkgs.nixlore.dev>
References: <77026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77026#issuecomment-630911997
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much, good work!

So far I only
- updated the version to 1.1.62.158
- changed the removed lines (steamcontroller check) from 65-96 to 66-97
- touched .ignore_cec file (similar to the touch .ignore_cpuinfo line) to avoid error messages about the missing cec-client binary

Now i'm probably stuck at the same point as you were, having problems with wrong shared library versions.
`/bin/bin/shell: Accessing a corrupted shared library
/bin/bin/screenblank: Accessing a corrupted shared library`
