From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can split objects be optional in Haskell compilation?
Date: Sat, 25 Jan 2014 10:43:08 +0000
Message-ID: <1586.c33286138@nixpkgs.nixlore.dev>
In-Reply-To: <1586@nixpkgs.nixlore.dev>
References: <1586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1586#issuecomment-33286138
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether I understand your use case correctly. There is an attribute "enableSplitObjs=False;" that you could set. Is that what your looking for?
