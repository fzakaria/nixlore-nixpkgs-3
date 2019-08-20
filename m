From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Tue, 20 Aug 2019 04:36:24 +0000
Message-ID: <66534.c522849377@nixpkgs.nixlore.dev>
In-Reply-To: <66534@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#issuecomment-522849377
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the module (I figure I can just use the "users" group instead of making a new group), and updated the package so it can be used with `udev.packages`.
