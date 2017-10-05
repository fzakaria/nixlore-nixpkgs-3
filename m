From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some user-set aliases get ignored
Date: Thu, 05 Oct 2017 19:59:28 +0000
Message-ID: <24560.c334575518@nixpkgs.nixlore.dev>
In-Reply-To: <24560@nixpkgs.nixlore.dev>
References: <24560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24560#issuecomment-334575518
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just discovered that `programs.bash.shellAliases` has priority over `environment.shellAliases` and causes all of `environment.shellAliases` to be ignored
