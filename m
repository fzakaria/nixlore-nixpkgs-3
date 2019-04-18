From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headers not linked from glibc-dev during buildFHSUserEnv
Date: Thu, 18 Apr 2019 06:53:52 +0000
Message-ID: <59745.c484379120@nixpkgs.nixlore.dev>
In-Reply-To: <59745@nixpkgs.nixlore.dev>
References: <59745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59745#issuecomment-484379120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should add `extraOutputsToInstall` like `buildEnv` has?
