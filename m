From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird memory leak.
Date: Wed, 28 Feb 2018 23:20:27 +0000
Message-ID: <35963.c369418517@nixpkgs.nixlore.dev>
In-Reply-To: <35963@nixpkgs.nixlore.dev>
References: <35963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35963#issuecomment-369418517
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `ps aux --sort=-%mem | awk 'NR<=2{print $0}` to find which process is using the most memory.
