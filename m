From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/misc: init
Date: Mon, 15 Oct 2018 08:31:13 +0000
Message-ID: <48439.c429754529@nixpkgs.nixlore.dev>
In-Reply-To: <48439@nixpkgs.nixlore.dev>
References: <48439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48439#issuecomment-429754529
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like "disable" options, as they result in more layers of negation, which can get pretty confusing. I think an "enable" or maybe better "allow" (since it's less suggestive that the default is not to) option would be better.
