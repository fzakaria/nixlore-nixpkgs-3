From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Tue, 04 Dec 2018 16:43:24 +0000
Message-ID: <51510.c444168882@nixpkgs.nixlore.dev>
In-Reply-To: <51510@nixpkgs.nixlore.dev>
References: <51510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51510#issuecomment-444168882
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`SOURCE_DATE_EPOCH` applies only for gcc >= 7, what about the early versions?
