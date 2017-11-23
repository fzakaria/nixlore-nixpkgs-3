From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: let name default to ${pname}-${version}
Date: Thu, 23 Nov 2017 17:28:00 +0000
Message-ID: <31173.c346671276@nixpkgs.nixlore.dev>
In-Reply-To: <31173@nixpkgs.nixlore.dev>
References: <31173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31173#issuecomment-346671276
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh You have to use `overridePythonAttrs`.
