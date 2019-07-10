From: "VS-X" <VS-X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undervolt: service contains "unrecognized arguments"
Date: Wed, 10 Jul 2019 14:32:18 +0000
Message-ID: <64475.c510086751@nixpkgs.nixlore.dev>
In-Reply-To: <64475@nixpkgs.nixlore.dev>
References: <64475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64475#issuecomment-510086751
X-GitHub-Login: VS-X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks for the help!
When I tried again and copied by piping to xclip the spaces were there, so there's that. Honestly I'm not sure how to solve it, without some major changes to the code.
However I can tell that the service works completely fine without Restart="no" and Type="oneshot', especially considering that "Restart=no" is the default unit behaviour.
