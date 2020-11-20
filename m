From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stack-data: init at 0.0.7
Date: Fri, 20 Nov 2020 20:43:35 +0000
Message-ID: <88494.c731397957@nixpkgs.nixlore.dev>
In-Reply-To: <88494@nixpkgs.nixlore.dev>
References: <88494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88494#issuecomment-731397957
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I realized `pname = "stack_data"` should have been normalized to `pname = "stack-data"` and then `repo = "stack_data"`.. Should I still fix that or leave it as it is?

That's more for the "attr" in `python-modules.nix`, the pname can match what's on pypi
