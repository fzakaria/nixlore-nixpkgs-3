From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: function to remove requirements.txt/setup.py constraints
Date: Fri, 23 Dec 2016 08:09:23 +0000
Message-ID: <21278.c268954254@nixpkgs.nixlore.dev>
In-Reply-To: <21278@nixpkgs.nixlore.dev>
References: <21278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21278#issuecomment-268954254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, many developers wrongly load the `requirements.txt` file and add the items to `install_requires`. Therefore, a method to just filter the `install_requires` and `setup_requires` values should be sufficient.

That's also why I opened an issue on the `setuptools` trackers, since I think it's best implemented there.
