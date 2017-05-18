From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openstack Keystone from Liberty to Ocata
Date: Thu, 18 May 2017 05:58:29 +0000
Message-ID: <25752.c302308618@nixpkgs.nixlore.dev>
In-Reply-To: <25752@nixpkgs.nixlore.dev>
References: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752#issuecomment-302308618
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you work with keystone? Do you import some of its modules? If so, then when you combine them with other packages you may end up with multiple versions of a package in a single closure.
