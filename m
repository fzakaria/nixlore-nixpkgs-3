From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libspatialite: builds fine on darwin, but platform is disabled
Date: Mon, 12 Sep 2016 20:55:14 +0000
Message-ID: <18537.c246490046@nixpkgs.nixlore.dev>
In-Reply-To: <18537@nixpkgs.nixlore.dev>
References: <18537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18537#issuecomment-246490046
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could make a pull request where you change `meta.platforms` to `unix`
