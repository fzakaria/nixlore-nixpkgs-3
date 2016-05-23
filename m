From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dict-de-any-igerman98: init at 20160407
Date: Mon, 23 May 2016 06:27:21 +0000
Message-ID: <15507.c220896889@nixpkgs.nixlore.dev>
In-Reply-To: <15507@nixpkgs.nixlore.dev>
References: <15507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15507#issuecomment-220896889
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having a closer look, some comments:
- Those commented out stuff in the Nix file ("XXX" and "sed"). Keep or discard?
- ispell is missing "meta" attributes.
