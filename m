From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Mon, 15 Aug 2016 09:53:10 +0000
Message-ID: <17749.c239767102@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-239767102
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I think the problem you describe is basically https://github.com/NixOS/nixpkgs/issues/11423.
https://github.com/NixOS/nixpkgs/issues/11423#issuecomment-238465989 works well for that.

@garbas, you proposed this solution as well, right?
