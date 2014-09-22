From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Mon, 22 Sep 2014 17:50:37 +0000
Message-ID: <4210.c56411734@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-56411734
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c The unpacker is now extensible: 3e33c975fb850e903feaac4925b8e267493a6205. So for instance, unzip support is no longer in setup.sh: d7b356f73b41640f5ee741f004c4fb41e0471d30.

Well, just adding an archiver to buildInputs is an improvement, thanks 
for letting know!

In builderDefs I didn't even need to do that, but oh well.
