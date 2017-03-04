From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Sat, 04 Mar 2017 23:42:39 +0000
Message-ID: <23438.c284193357@nixpkgs.nixlore.dev>
In-Reply-To: <23438@nixpkgs.nixlore.dev>
References: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438#issuecomment-284193357
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great. For `getmail` it was only about documentation. `setup.py` spends some effort to build the absolute path, and the comments complain that you cannot install using a relative path…

Short-circuited the simplest-to-kill part of all that. Thanks for noticing.
