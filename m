From: "energizah" <energizah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Sun, 14 Jun 2020 23:59:53 +0000
Message-ID: <67465.c643840661@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-643840661
X-GitHub-Login: energizah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parent directory of the installation target had insufficient permissions. `chmod o+rx` on that directory resolved the error.

Thanks to @euank for solving this.
