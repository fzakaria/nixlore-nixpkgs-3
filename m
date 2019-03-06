From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flit command not found when buildPythonPackage format='flit'
Date: Wed, 06 Mar 2019 12:43:45 +0000
Message-ID: <56917.c470093466@nixpkgs.nixlore.dev>
In-Reply-To: <56917@nixpkgs.nixlore.dev>
References: <56917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56917#issuecomment-470093466
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Fixed in a2736d27d16aecd1f2179e07db23bf1b6c0c4c46.
Note that your solution works, but most likely won't when cross-compiling.
