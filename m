From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 12 Jul 2019 12:33:05 +0000
Message-ID: <43795.c510869351@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-510869351
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now set up a basic [Hercules CI](https://hercules-ci.com) on the build server and successfully built the simple statically linked executable example.

The experience was quite smooth, and @domenkozar's "customer" support was also great.

I can't use it as the only CI _yet_ (waiting on some planned features such as showing PR-authors the build output), so I will run it in combination with another CI service until then (to be set up soon).
