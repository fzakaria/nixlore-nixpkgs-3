From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox will not install when run
Date: Tue, 30 Jan 2018 12:56:59 +0000
Message-ID: <34370.c361585364@nixpkgs.nixlore.dev>
In-Reply-To: <34370@nixpkgs.nixlore.dev>
References: <34370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34370#issuecomment-361585364
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is related to #31140. `buildFHSUserEnv` may not be adding `/etc/user/john` to the environment.
