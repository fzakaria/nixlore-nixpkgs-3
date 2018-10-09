From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eradicate: init at 0.2.1
Date: Tue, 09 Oct 2018 13:54:03 +0000
Message-ID: <47894.c428200889@nixpkgs.nixlore.dev>
In-Reply-To: <47894@nixpkgs.nixlore.dev>
References: <47894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47894#issuecomment-428200889
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean the script is in the tarball, but not installed into `$out`? That is often the case. You can still point to the source folder.
