From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaxg: init at 2018-07-20
Date: Tue, 24 Jul 2018 18:53:11 +0000
Message-ID: <43866.c407514243@nixpkgs.nixlore.dev>
In-Reply-To: <43866@nixpkgs.nixlore.dev>
References: <43866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43866#issuecomment-407514243
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some fixes:
 - Replaced makeWrapper with wrapProgram. This is the more proper nixos way, I just didn't know about it originally.
 - Set version date to the date of the last change rather than the date I decided to pull.
 - Minor formatting changes
