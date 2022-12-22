From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack doesn't properly have network access (when run inside Docker)
Date: Thu, 22 Dec 2022 05:01:02 +0000
Message-ID: <15168.c1362421723@nixpkgs.nixlore.dev>
In-Reply-To: <15168@nixpkgs.nixlore.dev>
References: <15168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15168#issuecomment-1362421723
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like this was solved by adding certs and `/etc/protocols`.  I'll go ahead and close.
