From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit: Split output breaks inflexible build systems (TensorFlow)
Date: Mon, 02 Oct 2017 19:04:47 +0000
Message-ID: <29575.c333633055@nixpkgs.nixlore.dev>
In-Reply-To: <29575@nixpkgs.nixlore.dev>
References: <29575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29575#issuecomment-333633055
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`symlinkJoin` does the trick nicely, thanks for the tip. Might be nice to add a note about it in the Nixpkgs manual section on multiple-output packages.

I think it makes sense to resume the TensorFlow discussion over at https://github.com/NixOS/nixpkgs/issues/29798
