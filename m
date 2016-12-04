From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rewrite buildPythonPackage, support `flit` format
Date: Sun, 04 Dec 2016 12:23:28 +0000
Message-ID: <20894.c264700846@nixpkgs.nixlore.dev>
In-Reply-To: <20894@nixpkgs.nixlore.dev>
References: <20894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20894#issuecomment-264700846
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im wondering, would it be possible to configure this based on buildInputs,

so that the different python packages would simply have their build tool as build input instead of going for constants
