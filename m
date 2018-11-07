From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pythonPackage.wrf-python
Date: Wed, 07 Nov 2018 16:01:14 +0000
Message-ID: <48835.c436674915@nixpkgs.nixlore.dev>
In-Reply-To: <48835@nixpkgs.nixlore.dev>
References: <48835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48835#issuecomment-436674915
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move to `gfortran` to `buildInputs = [ ]` if it is only a build dependency. Otherwise looks great to me!
