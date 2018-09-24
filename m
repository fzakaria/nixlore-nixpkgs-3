From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add aliases sub-option for virtual hosts
Date: Mon, 24 Sep 2018 08:12:13 +0000
Message-ID: <47224.c423902438@nixpkgs.nixlore.dev>
In-Reply-To: <47224@nixpkgs.nixlore.dev>
References: <47224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47224#issuecomment-423902438
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Consistency is good, but `serverAliases` would look rather out of place here, both semantically (why "server" if we're configuring a "virtual host"?) and stylistically (all other attributes here are short single words; nginx's and apache's virtual host configurations, on the contrary, use many multi-word attributes).
