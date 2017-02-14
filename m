From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darcs broken in master
Date: Tue, 14 Feb 2017 10:30:44 +0000
Message-ID: <22765.c279669434@nixpkgs.nixlore.dev>
In-Reply-To: <22765@nixpkgs.nixlore.dev>
References: <22765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22765#issuecomment-279669434
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a4ec1841da14fc98c5c35cc72242c23bb698d4ac works

8821b3899ec2d1dc89d3a8347c5af8173ab90c81 and 5d3bb96f622e62062945aa8e70a827449c21f686 and 6a472cf4c1b78580de79c79ca7d7b714f4d8d36e fail
with `fgl-5.5.3.0` complaining about `hspec >=2.1 && <2.3` not being available.

@peti ?
