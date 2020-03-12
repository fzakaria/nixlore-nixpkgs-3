From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 62: net-snmp-5.8: 1 advisory
Date: Thu, 12 Mar 2020 05:37:14 +0000
Message-ID: <56363.c598015571@nixpkgs.nixlore.dev>
In-Reply-To: <56363@nixpkgs.nixlore.dev>
References: <56363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56363#issuecomment-598015571
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not affect Nix. The vulnerability is incorrect permissions on the sample configuration file installed in /etc. The Nix derivation does not include that file.

This can be closed/ignored.
