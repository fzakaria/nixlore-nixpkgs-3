From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: Make it possible to adjust RAM allocation at runtime
Date: Fri, 24 Feb 2017 19:27:27 +0000
Message-ID: <23129.c282381856@nixpkgs.nixlore.dev>
In-Reply-To: <23129@nixpkgs.nixlore.dev>
References: <23129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23129#issuecomment-282381856
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh you're right, that totally does work.  I incorrectly assumed that the first instance of `-m <something>` on the qemu commandline would take precedence.
