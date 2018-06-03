From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers use only the first nameserver on the list
Date: Sun, 03 Jun 2018 12:31:49 +0000
Message-ID: <31412.c394159155@nixpkgs.nixlore.dev>
In-Reply-To: <31412@nixpkgs.nixlore.dev>
References: <31412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31412#issuecomment-394159155
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I needed to use `networking.networkmanager.appendNameservers` instead
