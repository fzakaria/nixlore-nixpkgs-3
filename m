From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:26:24 +0000
Message-ID: <17749.c240138056@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240138056
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW to clarify my thoughts towards @FRidh proposition: I like it much more than the current situation, and I think we probably should go there in the long run. However, I experience a broken browser when called from my IM client right now and I suspect that there are more breakages like this in the wild. `buildEnv` proposition requires a lot of work (grep for `PYTHONPATH` to get a rough estimate) and we need something to plug the leak now...
