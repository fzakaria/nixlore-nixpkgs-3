From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython breaks python programs that uses parantheses around future imports
Date: Mon, 14 May 2018 16:50:03 +0000
Message-ID: <40427.c388885814@nixpkgs.nixlore.dev>
In-Reply-To: <40427@nixpkgs.nixlore.dev>
References: <40427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40427#issuecomment-388885814
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct. Also, when using `runpy` it fixes `__file__` and can modify `__name__` when needed.
