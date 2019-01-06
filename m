From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pybind11 not installed correctly
Date: Sun, 06 Jan 2019 14:19:11 +0000
Message-ID: <53497.c451745131@nixpkgs.nixlore.dev>
In-Reply-To: <53497@nixpkgs.nixlore.dev>
References: <53497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53497#issuecomment-451745131
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. But adding pybind11 as a build dependency doesn't solve the build issue because it's not found, probably because nix pybind11 doesn't contain the python package. So pybind11 nix derivation needs fixing, if I understand correctly.
