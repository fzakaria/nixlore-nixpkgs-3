From: "jlelse" <jlelse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Tue, 10 Jul 2018 09:31:16 +0000
Message-ID: <34796.c403760945@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-403760945
X-GitHub-Login: jlelse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be also a good idea to specify a writable path as alternative for the $out folder, so you can just install Virtualbox and install the Ext Pack when needed?
