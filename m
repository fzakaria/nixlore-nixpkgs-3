From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Sat, 23 May 2020 09:28:41 +0000
Message-ID: <88213.c633014138@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-633014138
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I don't know if that helps, but I ran into the same issue and saw that there were errors about `patchelf` not being found. So I'm not sure if the commit you mentioned would do anything, but I could be wrong.

Also, using `x86_64-embedded` instead of `gnu64` seems to work fine, so maybe that helps narrowing down the issue.
