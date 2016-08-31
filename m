From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python: split buildPythonPackage into two functions
Date: Wed, 31 Aug 2016 09:41:01 +0000
Message-ID: <18143.c243712738@nixpkgs.nixlore.dev>
In-Reply-To: <18143@nixpkgs.nixlore.dev>
References: <18143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18143#issuecomment-243712738
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I like the idea to provide a custom mkDerivation.
After reading the commits, I must say that using the name mkDerivation is extremely confusing. I propose mkPythonDerivation ? In the above commits, it is difficult to tell from the context if mkDerivation comes from python or from stdenv.
