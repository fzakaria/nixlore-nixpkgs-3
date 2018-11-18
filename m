From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Sun, 18 Nov 2018 03:36:53 +0000
Message-ID: <49206.c439665159@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-439665159
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Could you try this commit:

https://github.com/matthewbauer/nixpkgs/commit/83fef595b1c8ee1b1907ec214aae555a5d4fa60a

This is definitely a generic-stack-builder thing because we aren't getting it in other places.
