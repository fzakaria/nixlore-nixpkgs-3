From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: add @ 1.15
Date: Sat, 19 Mar 2016 09:40:09 +0000
Message-ID: <14023.c198675098@nixpkgs.nixlore.dev>
In-Reply-To: <14023@nixpkgs.nixlore.dev>
References: <14023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14023#issuecomment-198675098
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try the `$(out)` syntax for makeFlags? They are being passed verbatim to make, so expansion occurs within make, not the shell (thus, `$out` won't work).
