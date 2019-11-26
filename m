From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow-bin build fails
Date: Tue, 26 Nov 2019 04:40:48 +0000
Message-ID: <73703.c558456603@nixpkgs.nixlore.dev>
In-Reply-To: <73703@nixpkgs.nixlore.dev>
References: <73703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73703#issuecomment-558456603
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also the reason why `tensorflow` broken on darwin

cc #71282
cc @timokau

I could not find whl for 0.15.0. This page lists some: https://www.tensorflow.org/install/pip
But 0.15 is not there for some reason.
