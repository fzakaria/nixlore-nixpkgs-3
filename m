From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildInputs of python3.4 broken by commit
Date: Sun, 10 Jan 2016 17:05:51 +0000
Message-ID: <12300.c170371511@nixpkgs.nixlore.dev>
In-Reply-To: <12300@nixpkgs.nixlore.dev>
References: <12300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12300#issuecomment-170371511
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildInputs is being defined twice, so the first instance is ignored, the lists need to be combined like my previous example.  see "let ... in" for the ignored buildInputs
