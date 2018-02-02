From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: init at 0.13
Date: Fri, 02 Feb 2018 21:27:15 +0000
Message-ID: <34532.c362712622@nixpkgs.nixlore.dev>
In-Reply-To: <34532@nixpkgs.nixlore.dev>
References: <34532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34532#issuecomment-362712622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it won't work unless you include `pytest` in `checkInputs`. Please test locally before pushing.
