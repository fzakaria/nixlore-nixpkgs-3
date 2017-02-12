From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.argparse was blocking 16.09 channel update
Date: Sun, 12 Feb 2017 09:30:16 +0000
Message-ID: <22697.c279206679@nixpkgs.nixlore.dev>
In-Reply-To: <22697@nixpkgs.nixlore.dev>
References: <22697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22697#issuecomment-279206679
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I've pushed c901d5bc6030823ce68d1b22fd9014d35e75d016 so that should get the channel going again.

Even so, its odd this error occurs, and even worse, that I cannot reproduce it.
