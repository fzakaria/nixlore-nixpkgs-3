From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python improvement: import all modules after the build is finished
Date: Tue, 02 Jun 2020 06:27:12 +0000
Message-ID: <3821.c637306851@nixpkgs.nixlore.dev>
In-Reply-To: <3821@nixpkgs.nixlore.dev>
References: <3821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3821#issuecomment-637306851
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have nowadays a `pythonImportsCheckHook` where one can list modules to import.

That hook could be extended to determine the list automatically.
