From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: backport parallel-make on macOS?
Date: Fri, 30 Nov 2018 00:32:44 +0000
Message-ID: <51251.c443046220@nixpkgs.nixlore.dev>
In-Reply-To: <51251@nixpkgs.nixlore.dev>
References: <51251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51251#issuecomment-443046220
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should be done in ranlib if possible and it can be fixed for all our Darwin builds. It seems like Postgres might not be the first or last to suffer from this.
