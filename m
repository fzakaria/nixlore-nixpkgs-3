From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: do not add user site directory to PYTHONPATH
Date: Mon, 31 Jul 2017 10:52:35 +0000
Message-ID: <26846.c319034582@nixpkgs.nixlore.dev>
In-Reply-To: <26846@nixpkgs.nixlore.dev>
References: <26846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26846#issuecomment-319034582
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stxlvt yes, we need to update our wrappers and `python.buildEnv` to set `PYTHONNOUSERSITE`. This will have to go in before 17.09.
