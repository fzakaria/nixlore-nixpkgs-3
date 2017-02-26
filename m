From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-sensor-proxy: init at 2.2 and nixos module
Date: Sun, 26 Feb 2017 13:13:52 +0000
Message-ID: <17303.c282555087@nixpkgs.nixlore.dev>
In-Reply-To: <17303@nixpkgs.nixlore.dev>
References: <17303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17303#issuecomment-282555087
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it does work for some hardware on 4.9, so I think we shouldn't
exclude that version, just because it requires suspend/resume.

It works on 4.10 for me here.
