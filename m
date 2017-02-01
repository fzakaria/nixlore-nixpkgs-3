From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmix: init at 16.12.1
Date: Wed, 01 Feb 2017 06:17:02 +0000
Message-ID: <22324.c276581489@nixpkgs.nixlore.dev>
In-Reply-To: <22324@nixpkgs.nixlore.dev>
References: <22324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22324#issuecomment-276581489
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added... It works without, though

I just tried, it doesn't without.


cmake is mentioning an unmet optional dependency - canberra.

As that is already part of KDE anyway, please add ```libcanberra_kde``` to ```buildInput```.
