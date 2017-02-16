From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mask `hostname`, `whoami` and `date` in builds
Date: Thu, 16 Feb 2017 21:18:36 +0000
Message-ID: <22849.c280463787@nixpkgs.nixlore.dev>
In-Reply-To: <22849@nixpkgs.nixlore.dev>
References: <22849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22849#issuecomment-280463787
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps use faketime (from libfaketime package)?
