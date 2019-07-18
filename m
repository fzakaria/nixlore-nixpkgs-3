From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: derivation includes a config file that is ignored and produces warning
Date: Thu, 18 Jul 2019 08:49:01 +0000
Message-ID: <65011.c512725840@nixpkgs.nixlore.dev>
In-Reply-To: <65011@nixpkgs.nixlore.dev>
References: <65011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65011#issuecomment-512725840
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strange thing is that the warning message implies that the files won't be read, but it seems like they're still being read, but they might not be read in the near future.
