From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Thu, 18 May 2017 18:28:21 +0000
Message-ID: <25609.c302502316@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-302502316
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think (not sure though) I should make `nbstripout` a Python module after all because it depends on IPython so one can easily end up having two different `ipython` executables (Python 2 and Python 3 variants) in the same environment. I'm just trying to run it with Python 3 now to make it work but it doesn't.
