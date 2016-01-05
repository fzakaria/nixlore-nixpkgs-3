From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] platformio: init at 2.7.0
Date: Tue, 05 Jan 2016 22:04:01 +0000
Message-ID: <12062.c169148359@nixpkgs.nixlore.dev>
In-Reply-To: <12062@nixpkgs.nixlore.dev>
References: <12062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12062#issuecomment-169148359
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't fail because of collisions, it failed because of job duration since it was building PyPy interpreter. Is `platformio` supported with PyPy? If not, please disable it in `buildPythonPackage`.
