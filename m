From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge2: init at 2.4.0
Date: Wed, 17 Aug 2016 22:21:44 +0000
Message-ID: <17796.c240567418@nixpkgs.nixlore.dev>
In-Reply-To: <17796@nixpkgs.nixlore.dev>
References: <17796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17796#issuecomment-240567418
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that QtWebKit is now available for Qt 5.6 and 5.7, so I swapped `qt55.callPackage` for the more generic `qt5.callPackage`.

Skrooge still does not work with Qt 5.7, but it compiles now fine with Qt 5.6. The error message remains, though.

@abbradar since you are also a new maintainer for Qt, do you have any idea why this is happening?

Thanks in advance
