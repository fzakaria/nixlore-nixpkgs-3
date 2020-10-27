From: "slonik-az" <slonik-az@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Tue, 27 Oct 2020 23:20:57 +0000
Message-ID: <62353.c717597927@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-717597927
X-GitHub-Login: slonik-az
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[nixpkgs-20.09] OpenSSH_8.3p1, OpenSSL 1.1.1g  21 Apr 2020 does not support Apple specific `UseKeychain` configuration parameter. Breaks everything for me.
