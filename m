From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove double wrapping from Python packaging
Date: Sat, 23 Mar 2019 07:59:48 +0000
Message-ID: <58130.c475849231@nixpkgs.nixlore.dev>
In-Reply-To: <58130@nixpkgs.nixlore.dev>
References: <58130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58130#issuecomment-475849231
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue, and if I recall correctly it was done in both places to make it work in certain cases when re-exec-ing itself (`qutebrowser`). It was a while ago.

Related issues:
https://github.com/NixOS/nixpkgs/issues/11168
https://github.com/NixOS/nixpkgs/pull/25985
https://github.com/NixOS/nixpkgs/pull/53816
