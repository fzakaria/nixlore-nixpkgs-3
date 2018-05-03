From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim pager prevents the automatic update of plugins requires typing
Date: Thu, 03 May 2018 04:34:56 +0000
Message-ID: <38748.c386189311@nixpkgs.nixlore.dev>
In-Reply-To: <38748@nixpkgs.nixlore.dev>
References: <38748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38748#issuecomment-386189311
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blame points to https://github.com/NixOS/nixpkgs/commit/7d80c755e8b66ebfded9034a604c4660ee1c25c0

~~Ran into this too. I actually managed to get thru them all but now I don't know where I'm supposed to find this generated expression - anyone know?~~ looks like it is in `./result`

The docs suggest running this command to generate a new expression, but we shouldn't have to fetch all these vim plugins to generate one new expression. Probably the instructions could be updated to say you should delete all but the new one in the meantime?

Running the original command gives me problematic results on my mac (may try linux later).

Also, once everything is fetched, of course you don't have the same issue... - this is what I get, followed by vim opening up with the result:
![image](https://user-images.githubusercontent.com/5614134/39560378-6c59efd8-4e52-11e8-9369-9f932bc018d2.png)
