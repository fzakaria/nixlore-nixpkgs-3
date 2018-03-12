From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A derivation to merge multiple outputs
Date: Mon, 12 Mar 2018 22:58:34 +0000
Message-ID: <36883.c372490403@nixpkgs.nixlore.dev>
In-Reply-To: <36883@nixpkgs.nixlore.dev>
References: <36883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36883#issuecomment-372490403
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! Thank you. I like ```symlinkJoin``` more since its shorter and it is clearly used in nixpkgs for the same purpose as what I had in mind.

I've opened #36886 to document this.
