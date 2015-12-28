From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add -beta and -unstable variants
Date: Mon, 28 Dec 2015 20:45:58 +0000
Message-ID: <11997.c167650781@nixpkgs.nixlore.dev>
In-Reply-To: <11997@nixpkgs.nixlore.dev>
References: <11997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11997#issuecomment-167650781
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that still applies to other distros who don't give you the possibility to enable widevine in chromium, where you definitely need chrome for that use case. But essentially our chromium can be configured to work just like chrome so we are kind of packaging the same software twice. (We copy over binary extensions from chrome and patch chromium to enable them)
