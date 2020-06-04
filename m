From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkbvalidate does not consult the services.xserver.xkbDir option
Date: Thu, 04 Jun 2020 06:50:50 +0000
Message-ID: <31138.c638640971@nixpkgs.nixlore.dev>
In-Reply-To: <31138@nixpkgs.nixlore.dev>
References: <31138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31138#issuecomment-638640971
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch I mentioned in this thread has since made its way into NixOS as `services.xserver.extraLayouts` option. This does not fix the issue but provides a way to declaretively install custom layouts and xkbvalidate works in this case.
