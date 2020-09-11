From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Fri, 11 Sep 2020 06:16:06 +0000
Message-ID: <18185.c690899305@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-690899305
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default image uses Python 3 as does nearly every application. There are a couple build-time dependencies for the default image that use Python 2, that are a bit harder to get around. Aside from that there's nothing to be done, so I am closing this.
