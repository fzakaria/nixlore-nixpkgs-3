From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.postgresql does not work without local authentication
Date: Sat, 05 Apr 2014 16:39:10 +0000
Message-ID: <1735.c39643435@nixpkgs.nixlore.dev>
In-Reply-To: <1735@nixpkgs.nixlore.dev>
References: <1735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1735#issuecomment-39643435
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, probably. I'm not sure what the real fix is - not sure how `preStart` would "know" whether or not it could make a local connection :/
