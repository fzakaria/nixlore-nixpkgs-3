From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdevelop! built-in console commands don't work
Date: Wed, 10 May 2017 17:28:18 +0000
Message-ID: <25559.c300554686@nixpkgs.nixlore.dev>
In-Reply-To: <25559@nixpkgs.nixlore.dev>
References: <25559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25559#issuecomment-300554686
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @glaebhoerl, thanks for reporting this, I don't myself use the kdevelop shell. I am currently testing out a patch that fixes up the kdevelop! script (hardcodes KDEV_BASEDIR to ${kdevplatform}/bin and also hardcodes $KDEV_BASEDIR/kdevelop to $out/bin since the former would break it). I will probably make a pull request that updates to 5.0.4 as well.
