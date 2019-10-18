From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add missing Plover deps
Date: Fri, 18 Oct 2019 14:01:43 +0000
Message-ID: <71335.c543761267@nixpkgs.nixlore.dev>
In-Reply-To: <71335@nixpkgs.nixlore.dev>
References: <71335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71335#issuecomment-543761267
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, and this is my mistake with 5a0665846ed4f3c742b3ff1c7336b0b387f180b7 but we should probably use buildPythonApplication not buildPythonPackage. Not sure if it should be a different PR or not.
