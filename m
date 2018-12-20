From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run x86 binaries on x86_64 (Exec format error)
Date: Thu, 20 Dec 2018 01:18:21 +0000
Message-ID: <51097.c448820897@nixpkgs.nixlore.dev>
In-Reply-To: <51097@nixpkgs.nixlore.dev>
References: <51097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51097#issuecomment-448820897
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be 64 bit for the x86_64-linux stdenv. But some packages use the i686 stdenv.
