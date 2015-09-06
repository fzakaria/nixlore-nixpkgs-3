From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package: Mathics
Date: Sun, 06 Sep 2015 20:05:51 +0000
Message-ID: <9664.c138122648@nixpkgs.nixlore.dev>
In-Reply-To: <9664@nixpkgs.nixlore.dev>
References: <9664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9664#issuecomment-138122648
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ImportError: No module named mathics.core.definitions`. Maybe it needs itself in $PYTHONPATH at test-time?
