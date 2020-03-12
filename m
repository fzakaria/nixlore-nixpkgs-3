From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 63: net-snmp-5.8: 1 advisory
Date: Thu, 12 Mar 2020 05:37:46 +0000
Message-ID: <57177.c598015691@nixpkgs.nixlore.dev>
In-Reply-To: <57177@nixpkgs.nixlore.dev>
References: <57177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57177#issuecomment-598015691
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same resolution as #56363: does not affect Nix derivation, the vulnerability is incorrect permissions on the sample configuration file installed in /etc. The Nix derivation does not include that file.

Can be closed/ignored.
