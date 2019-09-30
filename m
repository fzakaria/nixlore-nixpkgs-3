From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: init at 0.1.5
Date: Mon, 30 Sep 2019 17:57:17 +0000
Message-ID: <69020.c536677009@nixpkgs.nixlore.dev>
In-Reply-To: <69020@nixpkgs.nixlore.dev>
References: <69020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69020#issuecomment-536677009
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! It also made me realize that the `.desktop` in the wrapper was still pointing to the unwrapped binary. Gnvim works even better for me now, with all the good pretty colors!
