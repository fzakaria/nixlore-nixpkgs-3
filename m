From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Mon, 30 Mar 2020 09:31:33 +0000
Message-ID: <82082.c605889505@nixpkgs.nixlore.dev>
In-Reply-To: <82082@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#issuecomment-605889505
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may have to restrict the platforms: it seems to require SSE, which rules out i686 and aarch64.
