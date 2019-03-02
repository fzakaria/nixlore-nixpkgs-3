From: "chris81" <chris81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken screen locker
Date: Sat, 02 Mar 2019 18:49:05 +0000
Message-ID: <56195.c468948729@nixpkgs.nixlore.dev>
In-Reply-To: <56195@nixpkgs.nixlore.dev>
References: <56195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56195#issuecomment-468948729
X-GitHub-Login: chris81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timor, thanks for the hints. Searching for old qt packages like in #55994 solved the issue. Seems that I had some manually installed packages in the profile of root. Strange that the packages of root seep through to my normal user.
