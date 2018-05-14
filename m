From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Mon, 14 May 2018 18:49:49 +0000
Message-ID: <39831.c388923249@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-388923249
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `master` branch and in the unstable channels unwrapped Libreoffice is available as `libreoffice.libreoffice` package. 

`env -i PATH=$PATH LOCALE_ARCHIVE=$LOCALE_ARCHIVE DISPLAY=$DISPLAY HOME=$HOME LC_ALL=de_DE.UTF-8 libreoffice` doesn't complain about locales, so I am trying to narrow down what is going on…
