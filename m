From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix tests on some machines
Date: Tue, 07 May 2019 23:45:07 +0000
Message-ID: <61059.c490293825@nixpkgs.nixlore.dev>
In-Reply-To: <61059@nixpkgs.nixlore.dev>
References: <61059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61059#issuecomment-490293825
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those tests must have been disabled unconditionally even though they only fail on macOS.
