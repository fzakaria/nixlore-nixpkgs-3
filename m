From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Buildbot is broken
Date: Mon, 20 Jul 2015 20:23:37 +0000
Message-ID: <8909.c123021052@nixpkgs.nixlore.dev>
In-Reply-To: <8909@nixpkgs.nixlore.dev>
References: <8909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8909#issuecomment-123021052
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from fixing the sqlalchemy version, we should fix the test (remove `doCheck = false` from buildbot expression).
