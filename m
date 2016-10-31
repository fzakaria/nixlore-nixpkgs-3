From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Mon, 31 Oct 2016 13:57:06 +0000
Message-ID: <15931.c257300100@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-257300100
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat how do we proceed? Do you commit your version, or do I submit a pull request (probably, better commented)? 

I think, that your solutions is more reliable in the sense that it doesn't require any further hooks for packages dependent on boost. I doubt that regular users will pay much attention to assert messages anyway, so the only disadvantage is for developers willing to use boost test or assert libraries. For those cases I suggest  to make it possible to turn the fixup hook off.
