From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weechat crashes on launch under Ubuntu
Date: Wed, 03 Jul 2019 12:58:47 +0000
Message-ID: <64167.c508082200@nixpkgs.nixlore.dev>
In-Reply-To: <64167@nixpkgs.nixlore.dev>
References: <64167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64167#issuecomment-508082200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an impurity. Apparently it picks up your systems' Python which it should not do.
