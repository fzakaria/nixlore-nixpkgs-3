From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix fallout from GCC 7
Date: Sat, 17 Feb 2018 20:00:36 +0000
Message-ID: <31747.c366467454@nixpkgs.nixlore.dev>
In-Reply-To: <31747@nixpkgs.nixlore.dev>
References: <31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31747#issuecomment-366467454
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, I used `stdenv.shell` until not using arrays became too annoying, and forgot to switch to bash. Pushed a fix to master for now.
