From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miso: init at 0.2.0.0
Date: Wed, 12 Jul 2017 14:44:32 +0000
Message-ID: <27322.c314791904@nixpkgs.nixlore.dev>
In-Reply-To: <27322@nixpkgs.nixlore.dev>
References: <27322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27322#issuecomment-314791904
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti thanks for review, I forgot to include the entire derivation with correct dependencies. I then also forgot to include the final `{}` in the call to `callPackage`.... :)
