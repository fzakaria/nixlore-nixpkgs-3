From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Sun, 09 Jan 2022 19:03:16 +0000
Message-ID: <23438.c1008355385@nixpkgs.nixlore.dev>
In-Reply-To: <23438@nixpkgs.nixlore.dev>
References: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438#issuecomment-1008355385
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's still an upstream issue. There is no spec for dealing with these files when using wheels.
https://discuss.python.org/t/should-there-be-a-new-standard-for-installing-arbitrary-data-files/7853
