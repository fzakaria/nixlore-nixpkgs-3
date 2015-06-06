From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heimdal: cannot find pthreads
Date: Sat, 06 Jun 2015 07:24:52 +0000
Message-ID: <7470.c109542823@nixpkgs.nixlore.dev>
In-Reply-To: <7470@nixpkgs.nixlore.dev>
References: <7470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7470#issuecomment-109542823
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see 6cfea50ad14b3225226e64bd77925dc05a593689 (I assume because of patch dependencies). Testing with that commit reverted now.
