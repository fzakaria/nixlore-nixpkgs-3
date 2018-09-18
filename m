From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Tue, 18 Sep 2018 08:02:31 +0000
Message-ID: <46274.c422295335@nixpkgs.nixlore.dev>
In-Reply-To: <46274@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#issuecomment-422295335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am aware of the issue and it will be fixed in the next meson release (#46020). At the moment we try to fix this by adding `python` before `meson` in `nativeBuildInputs` but I am not sure 100% sure it will work for Python programs. What expression do you have?
