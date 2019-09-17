From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Tue, 17 Sep 2019 11:50:07 +0000
Message-ID: <68546.c532186286@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-532186286
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming I think the best we can do is to actively maintain the package, like we have to do for other packages whose source does not disappear upon new releases (e.g., tor itself, firefox, linux).   For known vulnerable versions, we can add insecure markings.
