From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Mon, 30 Mar 2020 21:32:28 +0000
Message-ID: <82082.c606263010@nixpkgs.nixlore.dev>
In-Reply-To: <82082@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#issuecomment-606263010
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or is there something more specific?

No, I don't think there is anything more specific. 
If it's cross-platform try using `platforms.x86_64`, otherwise restrict it to linux only with "x86_64-linux".
