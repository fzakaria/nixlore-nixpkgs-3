From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdfview: hardcode qmake files
Date: Fri, 25 Oct 2019 18:55:24 +0000
Message-ID: <71887.c546471659@nixpkgs.nixlore.dev>
In-Reply-To: <71887@nixpkgs.nixlore.dev>
References: <71887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71887#issuecomment-546471659
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually you just needed to escape it to safely pass it to qmake via env shell
Done in 7bb372b664ee48d552c0d3ff798e6aa00d2498bb
