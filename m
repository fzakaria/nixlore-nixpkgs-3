From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Thu, 27 Dec 2018 23:50:15 +0000
Message-ID: <52859.c450255724@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-450255724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mainly chose to put it here as meson does the same in its own setup hook. Also, with more and more build systems, multiple-outputs would explode.
