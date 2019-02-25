From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.5.2 -> 1.6.0
Date: Mon, 25 Feb 2019 14:29:04 +0000
Message-ID: <56349.c467031384@nixpkgs.nixlore.dev>
In-Reply-To: <56349@nixpkgs.nixlore.dev>
References: <56349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56349#issuecomment-467031384
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting
```
WARNING: Combining PyQt 5.11.3 with Qt 5.12.0 is unsupported! Ensure all versions are newer than 5.12 to avoid potential issues.
```
That should be fixed once we upgrade our PyQt version.
