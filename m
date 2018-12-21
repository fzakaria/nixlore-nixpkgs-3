From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqt5: fix sip dependency
Date: Fri, 21 Dec 2018 13:08:54 +0000
Message-ID: <52613.c449384138@nixpkgs.nixlore.dev>
In-Reply-To: <52613@nixpkgs.nixlore.dev>
References: <52613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52613#issuecomment-449384138
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I had to rewrite it a bit. I first tried to skip the module rename by only linking to the library but this wasn't enough.

I didn't try to find side effects of this name changing though
