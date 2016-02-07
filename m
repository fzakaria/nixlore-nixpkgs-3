From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to specify interface for defaultGateway6
Date: Sun, 07 Feb 2016 15:46:54 +0000
Message-ID: <12500.c181035302@nixpkgs.nixlore.dev>
In-Reply-To: <12500@nixpkgs.nixlore.dev>
References: <12500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12500#issuecomment-181035302
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not yet sure how to fix this issue in a clean way.
I was thinking about adding a new device route functionality to properly configure how to reach the gateway. Unfortunately this will not help with the link local issue. 
Any input on this is appreciated.
