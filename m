From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: Fix Darwin build
Date: Fri, 27 Mar 2015 19:35:05 +0000
Message-ID: <7023.c87067183@nixpkgs.nixlore.dev>
In-Reply-To: <7023@nixpkgs.nixlore.dev>
References: <7023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7023#issuecomment-87067183
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we should probably do that; `cc-wrapper` would be a good place to do it, as it's central and would also remove a layer of indirection in the checks.
