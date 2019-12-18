From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos android sdk license
Date: Wed, 18 Dec 2019 22:52:28 +0000
Message-ID: <23910.c567248403@nixpkgs.nixlore.dev>
In-Reply-To: <23910@nixpkgs.nixlore.dev>
References: <23910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-567248403
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it possible to run `echo yes | $PATH/bin/sdkmanager --update` in `postInsstall` hooks? As if the user run the sdk after install. Since user able to install the SDK, it must have accept the license through the expression.
