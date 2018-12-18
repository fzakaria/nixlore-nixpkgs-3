From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm-format fails to install alongside elm (darwin)
Date: Tue, 18 Dec 2018 02:32:55 +0000
Message-ID: <52118.c448074689@nixpkgs.nixlore.dev>
In-Reply-To: <52118@nixpkgs.nixlore.dev>
References: <52118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52118#issuecomment-448074689
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually we need a ```justStaticExecutables``` for these to work currently. Not sure if that is currently possible? You can also set meta.priority to a different number for each (default is 5).

/cc @domenkozar @jerith666
