From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split off perl-dependent components of groff?
Date: Sun, 30 Dec 2018 00:29:41 +0000
Message-ID: <26892.c450530741@nixpkgs.nixlore.dev>
In-Reply-To: <26892@nixpkgs.nixlore.dev>
References: <26892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26892#issuecomment-450530741
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split has been done in the above PR. Now invoking the pdf driver with `-T` is kind of broken, but that’s a different issue.
