From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: example dont work in 15.17.1.4. Including a derivation using callPackage
Date: Mon, 28 Oct 2019 15:56:10 +0000
Message-ID: <72167.c547014426@nixpkgs.nixlore.dev>
In-Reply-To: <72167@nixpkgs.nixlore.dev>
References: <72167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72167#issuecomment-547014426
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just add `fetchPypi` to the function parameters...
