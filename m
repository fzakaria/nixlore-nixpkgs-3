From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darcs broken in master
Date: Tue, 14 Feb 2017 12:15:06 +0000
Message-ID: <22765.c279692161@nixpkgs.nixlore.dev>
In-Reply-To: <22765@nixpkgs.nixlore.dev>
References: <22765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22765#issuecomment-279692161
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as I have mentioned the build fails at `fgl` (Darcs has its own workarounds in the top-level `darcs` expression). Jailbreaking the `hspec` requirement does seem to be enough.
