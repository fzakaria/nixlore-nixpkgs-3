From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Thu, 19 Dec 2019 08:58:46 +0000
Message-ID: <75832.c567398505@nixpkgs.nixlore.dev>
In-Reply-To: <75832@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832#issuecomment-567398505
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is coming from `sodium-native`, not from `dat`, so you need to put the `buildInputs` there instead.
