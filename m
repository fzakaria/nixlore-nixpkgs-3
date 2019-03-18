From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Mon, 18 Mar 2019 22:51:31 +0000
Message-ID: <57838.c474131554@nixpkgs.nixlore.dev>
In-Reply-To: <57838@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#issuecomment-474131554
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp said:
> Would it be possible to share more with the `riot-web` package?

The `riot-desktop` package is already based on the `riot-web` expression and only builds what's necessary to wrap it. I don't think it can be factorised further.
