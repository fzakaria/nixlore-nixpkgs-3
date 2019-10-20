From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: 2019.3 -> 2019.5
Date: Sun, 20 Oct 2019 23:50:42 +0000
Message-ID: <71476.r304288231@nixpkgs.nixlore.dev>
In-Reply-To: <71476@nixpkgs.nixlore.dev>
References: <71476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71476#pullrequestreview-304288231
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this and tested it on NixOS with sandboxing, and built up through NumPy on py2/py3.  Seems to be working fine, but I did not test Darwin explicitly besides updating the sha256.

CC @markuskowa @smaret
