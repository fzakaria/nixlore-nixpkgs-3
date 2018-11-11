From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 13:23:12 +0000
Message-ID: <50231.c437669889@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-437669889
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can make the test pass by setting `PYTHONIOENCODING=utf-8` (got it from [here](https://stackoverflow.com/questions/492483/setting-the-correct-encoding-when-piping-stdout-in-python/6362647#6362647) before running the test.
