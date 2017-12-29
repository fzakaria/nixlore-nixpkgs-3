From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU Octave has lost its GUI?
Date: Fri, 29 Dec 2017 21:45:28 +0000
Message-ID: <33160.c354504078@nixpkgs.nixlore.dev>
In-Reply-To: <33160@nixpkgs.nixlore.dev>
References: <33160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33160#issuecomment-354504078
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not terribly familiar with the history here, but it looks like octave has [optional parameters](https://github.com/NixOS/nixpkgs/commit/37e6b8ec80935108ae8ab9b35f99c2587aeb32ca) for QT that would provide a GUI.

I'm guessing these are only provided by default in the `octaveFull` package? Do you have `octave` or `octaveFull` installed in your environment?
