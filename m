From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Home Directory Permissions
Date: Tue, 20 Mar 2018 16:16:29 +0000
Message-ID: <10888.c374659295@nixpkgs.nixlore.dev>
In-Reply-To: <10888@nixpkgs.nixlore.dev>
References: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888#issuecomment-374659295
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening. Furthermore, switching my only user's `home` from "/home/users/username" to just "/home/username" does not delete the empty "/home/users" directory, although I'm not sure if that should be expected or not.
