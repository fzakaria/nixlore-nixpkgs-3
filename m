From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: add prefix to pname
Date: Sun, 29 Mar 2020 10:26:57 +0000
Message-ID: <83656.c605615134@nixpkgs.nixlore.dev>
In-Reply-To: <83656@nixpkgs.nixlore.dev>
References: <83656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83656#issuecomment-605615134
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is backwards-incompatible and forces packages to pass in a `pname`.
