From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK themes and icons can be selected, but not loading.
Date: Wed, 20 Dec 2017 04:25:37 +0000
Message-ID: <13537.c352961544@nixpkgs.nixlore.dev>
In-Reply-To: <13537@nixpkgs.nixlore.dev>
References: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-352961544
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be largely solved by now except for icon theme cache: to fix the missing cache, there should be a an additional step to generate it during the build.
