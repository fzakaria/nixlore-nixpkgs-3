From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Wed, 24 Jan 2018 17:44:58 +0000
Message-ID: <34231.c360215639@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-360215639
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally we can remove many encoding work-arounds in `checkPhase`: https://docs.python.org/3.7/whatsnew/3.7.html#pep-538-legacy-c-locale-coercion

Also great for my own projects and sanity.
