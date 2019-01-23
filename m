From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable i3pystatus tests
Date: Wed, 23 Jan 2019 01:47:50 +0000
Message-ID: <54409.c456636341@nixpkgs.nixlore.dev>
In-Reply-To: <54409@nixpkgs.nixlore.dev>
References: <54409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54409#issuecomment-456636341
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed the issue to better reflect the problem at hand. According to python's documentation, CDLL uses dlopen. Wouldn't it be easier to wrap/modify LD_LIBRARY_PATH instead of patching the source ?
