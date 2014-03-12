From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git has an undeclared runtime dependency on ssh
Date: Wed, 12 Mar 2014 10:29:39 +0000
Message-ID: <1923.c37393898@nixpkgs.nixlore.dev>
In-Reply-To: <1923@nixpkgs.nixlore.dev>
References: <1923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1923#issuecomment-37393898
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd be very much in favor of patching git to call `ssh` via an absolute path. At the same time, maintaining that patch over time is tedious and error-prone work, and I'd rather not be responsible for that. IMHO, patching SSH would be a feasible alternative only if we get that patch included upstream.
