From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Tue, 17 Jul 2018 23:46:15 +0000
Message-ID: <43397.c405762942@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-405762942
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should just be able to put it in cmakeFlags I believe. It’s not that important though sice i think what you have is equivalent.

You should mark the package as linux only here though because it looks like there is some issues on macOS.
