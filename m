From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: update reference archive hash
Date: Sun, 24 Nov 2019 04:30:34 +0000
Message-ID: <74008.c557856911@nixpkgs.nixlore.dev>
In-Reply-To: <74008@nixpkgs.nixlore.dev>
References: <74008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74008#issuecomment-557856911
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May we remove or separate this `reference.zip` ?

I'm not sure of its purpose, but it seems required only when making a dist build:
https://github.com/processing/processing/blob/37108add372272d7b1fc23d2500dce911c4d1098/build/build.xml#L417
