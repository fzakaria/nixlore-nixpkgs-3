From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] buildPythonPackage/buildPythonApplication no longer provides pip nor other CLI executables in buildInputs or propagatedBuildInputs
Date: Thu, 02 May 2019 02:42:27 +0000
Message-ID: <60243.c488537639@nixpkgs.nixlore.dev>
In-Reply-To: <60243@nixpkgs.nixlore.dev>
References: <60243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60243#issuecomment-488537639
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda So what does that mean for Python dependencies that have both library and executables? Does that mean you have to duplicate them into the `nativeBuildInputs` and `propagatedBuildInputs`?
