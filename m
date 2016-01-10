From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildInputs of python3.4 broken by commit
Date: Sun, 10 Jan 2016 17:06:52 +0000
Message-ID: <12300.c170371574@nixpkgs.nixlore.dev>
In-Reply-To: <12300@nixpkgs.nixlore.dev>
References: <12300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12300#issuecomment-170371574
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel good point. I'm trying to understand how it worked before that commit though. I didn't see any `inherit buildInputs` before!
