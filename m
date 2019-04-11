From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Thu, 11 Apr 2019 20:06:02 +0000
Message-ID: <59231.c482291581@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#issuecomment-482291581
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing in misc ends up in output, nor does anything that _does_ end up in output appear to reference numpy.  Creating additional outputs for the misc tools might be sensible but I'm not interested in working on that as I've never yet had occasion to use anything from the misc directory.
