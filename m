From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: fix preFixup failing
Date: Sun, 16 Apr 2017 12:23:25 +0000
Message-ID: <24942.c294348958@nixpkgs.nixlore.dev>
In-Reply-To: <24942@nixpkgs.nixlore.dev>
References: <24942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24942#issuecomment-294348958
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution is to use `${!outputBin}` instead, if it is set, or some other way besides simply ignoring the error.
