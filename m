From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmeter: 2.11 -> 3.3 and fix java command not found
Date: Fri, 29 Dec 2017 11:52:24 +0000
Message-ID: <33081.c354436634@nixpkgs.nixlore.dev>
In-Reply-To: <33081@nixpkgs.nixlore.dev>
References: <33081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33081#issuecomment-354436634
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we add?

    platforms = [  "x86_64-linux" "x86_64-darwin" ];
