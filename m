From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtrx: remove p7zip, since it's unsafe
Date: Wed, 27 May 2020 10:54:55 +0000
Message-ID: <88974.c634583877@nixpkgs.nixlore.dev>
In-Reply-To: <88974@nixpkgs.nixlore.dev>
References: <88974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88974#issuecomment-634583877
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes `nixpkgs-review pr 88974` & `dtrx --help` test & extraction test of a zip file and throws an exception on a 7z archive (not a helpful one, but that is an upstream issue), which is ok, as 7zip support is removed with this PR. (p7zip is abandonded and marked as insecure).
