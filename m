From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Placeholder for sha256s to avoid length check
Date: Fri, 29 Jun 2018 21:12:00 +0000
Message-ID: <42736.c401475282@nixpkgs.nixlore.dev>
In-Reply-To: <42736@nixpkgs.nixlore.dev>
References: <42736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42736#issuecomment-401475282
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I prefer to go to the start of the string and then type this vim:
`vt"r0`
So I do not need to care about length, but still I need to copy some random hash.
