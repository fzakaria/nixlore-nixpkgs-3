From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work after install
Date: Fri, 03 Mar 2017 23:01:36 +0000
Message-ID: <23433.c284094562@nixpkgs.nixlore.dev>
In-Reply-To: <23433@nixpkgs.nixlore.dev>
References: <23433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23433#issuecomment-284094562
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into this. Out of curiosity, could you print what this gives you?

    $ head -n 1 < "$(which ycmd)"
