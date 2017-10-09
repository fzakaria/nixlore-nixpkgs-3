From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix for running Django on Darwin/macOS
Date: Mon, 09 Oct 2017 16:03:19 +0000
Message-ID: <27685.c335202970@nixpkgs.nixlore.dev>
In-Reply-To: <27685@nixpkgs.nixlore.dev>
References: <27685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27685#issuecomment-335202970
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svniemeijer you can use `stdenv.hostPlatform.extensions.sharedLibrary` as extension (and it includes the dot).
