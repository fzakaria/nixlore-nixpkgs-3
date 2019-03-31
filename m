From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.jsbeautifier is failing on master and 19.03
Date: Sun, 31 Mar 2019 18:24:53 +0000
Message-ID: <58608.c478365696@nixpkgs.nixlore.dev>
In-Reply-To: <58608@nixpkgs.nixlore.dev>
References: <58608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58608#issuecomment-478365696
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was not happening back in dea01b84a5e4fa7711346a7d1dac747ccf92350d. I believe this started happening with version 1.8.0rc2 when test-packer was introduced upstream. https://github.com/beautify-web/js-beautify/commit/63013ff707277ec25de39b4bcbd294b91dbf3bc5
