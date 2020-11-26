From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incompatible chrome and chromedriver
Date: Thu, 26 Nov 2020 17:46:12 +0000
Message-ID: <85629.c734423289@nixpkgs.nixlore.dev>
In-Reply-To: <85629@nixpkgs.nixlore.dev>
References: <85629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85629#issuecomment-734423289
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I've just opened #105054 which should resolve this issue and prevent such problems in the future.
@alexanderkranga / ChromeDriver maintainers: Could you test that PR? I only verified that `chromedriver` still builds.
