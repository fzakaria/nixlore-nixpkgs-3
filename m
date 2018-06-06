From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++5 broken on master
Date: Wed, 06 Jun 2018 15:46:01 +0000
Message-ID: <41585.c395116886@nixpkgs.nixlore.dev>
In-Reply-To: <41585@nixpkgs.nixlore.dev>
References: <41585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41585#issuecomment-395116886
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've made a pull request removing the dependency. The only other thing that depends on `libstdc++5` is Unreal Tournament 2004, which I have no clue about, so I'm leaving it alone, and this issue open.
