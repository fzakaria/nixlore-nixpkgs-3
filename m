From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: Enable tests
Date: Mon, 13 Nov 2017 04:02:37 +0000
Message-ID: <31582.c343804654@nixpkgs.nixlore.dev>
In-Reply-To: <31582@nixpkgs.nixlore.dev>
References: <31582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31582#issuecomment-343804654
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like to convert this into `buildPythonApplication` using `pythonPackages.callPackage`, replace inherit with function arguments, remove the override of the list of phases, replace pythonPath with propagatedBuildInputs, and use checkInputs for the new dependencies?
