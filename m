From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The developPackage function generates a different hash every time
Date: Thu, 12 Oct 2017 14:25:37 +0000
Message-ID: <30331.c336153653@nixpkgs.nixlore.dev>
In-Reply-To: <30331@nixpkgs.nixlore.dev>
References: <30331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30331#issuecomment-336153653
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I tried this.  If I remove the `result` symlink, then it gets the cached version.  So I guess the `developPackage` function just has to be modified to filter that out (and/or maybe allow the user to filter out certain files).
