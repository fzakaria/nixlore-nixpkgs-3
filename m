From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pssh: ensure runtime dependencies are propagated
Date: Fri, 20 Jul 2018 10:05:17 +0000
Message-ID: <43820.c406554406@nixpkgs.nixlore.dev>
In-Reply-To: <43820@nixpkgs.nixlore.dev>
References: <43820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43820#issuecomment-406554406
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize this isn't necessary — I was encountering a problem in which prsync wasn't  finding rsync, and assumed I needed to make rsync a dependency, but I now realize it was just because I had a `-e` argument that didn't use an absolute path, so that's my problem. Closing.
