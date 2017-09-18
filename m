From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix coturn to also come properly up if dhcpcd is used.
Date: Mon, 18 Sep 2017 09:21:09 +0000
Message-ID: <29415.c330167556@nixpkgs.nixlore.dev>
In-Reply-To: <29415@nixpkgs.nixlore.dev>
References: <29415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29415#issuecomment-330167556
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith thanks for the doc pointer, that was really helpful! It seems coturn is not a well written service and we have to deal with it, thus the need of network-online.target. I fixed the PR accordingly!
