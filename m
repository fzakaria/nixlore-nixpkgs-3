From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: generalize binary test checkbox
Date: Sun, 11 Mar 2018 07:57:44 +0000
Message-ID: <36786.c372096625@nixpkgs.nixlore.dev>
In-Reply-To: <36786@nixpkgs.nixlore.dev>
References: <36786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36786#issuecomment-372096625
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many derivations don't produce a binary, but several libraries or
scripts. Therefore the bullet point about testing shouldn't focus on
testing binaries only, but on everything which lives in `./result`

Yes and no. Testing libraries may be much harder, so the scope really is `/bin`. In that case, replace "binaries" with "executables"?
