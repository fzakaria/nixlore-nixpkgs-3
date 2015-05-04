From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv pulling in impure paths
Date: Mon, 04 May 2015 14:54:03 +0000
Message-ID: <6925.c98738989@nixpkgs.nixlore.dev>
In-Reply-To: <6925@nixpkgs.nixlore.dev>
References: <6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6925#issuecomment-98738989
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KaiSforza Are these options opencv-specific, or can they be generalized to any cmake project? We keep running into problems like this where cmake derivations pull in non-pure paths, and we have yet to find a solid way to address this.
