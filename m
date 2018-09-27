From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add developer accessible backdoor to VM tests infrastructure.
Date: Thu, 27 Sep 2018 12:43:48 +0000
Message-ID: <47418.c425076361@nixpkgs.nixlore.dev>
In-Reply-To: <47418@nixpkgs.nixlore.dev>
References: <47418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47418#issuecomment-425076361
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iirc, `$TMPDIR` is `/build/.....` in the sandbox, which is backed by `/tmp/.....` on the host.
This is a great addition. I won't let perfect get in the way of better.
