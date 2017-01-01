From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpacpi-bat: init at 3.0
Date: Sun, 01 Jan 2017 21:07:34 +0000
Message-ID: <20213.c269919685@nixpkgs.nixlore.dev>
In-Reply-To: <20213@nixpkgs.nixlore.dev>
References: <20213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20213#issuecomment-269919685
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu Just took another look at this. The tpacpi-bat that comes with tlp is only used internally, and I think replacing it is unnecessary and might break something.
