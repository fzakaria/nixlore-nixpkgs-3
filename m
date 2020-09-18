From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading EC2 from 18.09 to 19.03 fails
Date: Fri, 18 Sep 2020 19:25:58 +0000
Message-ID: <62824.c695045281@nixpkgs.nixlore.dev>
In-Reply-To: <62824@nixpkgs.nixlore.dev>
References: <62824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62824#issuecomment-695045281
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much @damianbaar, your solution worked perfectly,

I also got the issue on nixops. In case it helps anyone, here's how I'm appliyng the fix: https://github.com/steve-chavez/postgrest-benchmark/blob/7939c3a8e9d0fe8a011b3a6e3a18f191c97579a9/deploy.nix#L95.
