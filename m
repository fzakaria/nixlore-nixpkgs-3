From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask-Login: Exception during build
Date: Sun, 05 Mar 2017 09:57:00 +0000
Message-ID: <22978.c284217425@nixpkgs.nixlore.dev>
In-Reply-To: <22978@nixpkgs.nixlore.dev>
References: <22978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22978#issuecomment-284217425
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a broken test. This is an issue for upstream (Flask-Login) to fix. Until then, you might want to disable this single test in the Nixpkgs expression using the NOSE_EXCLUDE env variable. Grep Nixpkgs for this env var and you will see it is used several times.
