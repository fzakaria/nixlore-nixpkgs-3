From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: init at 0.5.2.1
Date: Sun, 26 May 2019 21:33:08 +0000
Message-ID: <61742.c496033210@nixpkgs.nixlore.dev>
In-Reply-To: <61742@nixpkgs.nixlore.dev>
References: <61742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-496033210
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could add some options to the package like `javaLibs` and then add the needed libs. Then everybody could collaborate on what libraries are actually needed and we wouldn't need to blow up the package size because not everything needs to be enabled by default.
