From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set MAIL to mailspool
Date: Wed, 18 Mar 2015 09:51:10 +0000
Message-ID: <6571.c82856894@nixpkgs.nixlore.dev>
In-Reply-To: <6571@nixpkgs.nixlore.dev>
References: <6571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6571#issuecomment-82856894
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it would be best to ensure that all MUAs in Nixpkgs are compiled to use `/var/spool/mail` by default to make sure they work without any configuration at all.
