From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: init at 1.4
Date: Sun, 24 Apr 2016 12:30:41 +0000
Message-ID: <14901.c213950836@nixpkgs.nixlore.dev>
In-Reply-To: <14901@nixpkgs.nixlore.dev>
References: <14901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14901#issuecomment-213950836
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, indeed... if there is just a version which can parse os-release and is compatible, it would be ideal.

Also `lsb_release` is not compatible with `os-release` and it works for us purely by chance because `nixos-release` is the first file that it finds. Try using it for `znixos-release`.
