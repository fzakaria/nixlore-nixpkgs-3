From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] platformio: init at 2.7.0
Date: Wed, 06 Jan 2016 09:13:38 +0000
Message-ID: <12062.c169272856@nixpkgs.nixlore.dev>
In-Reply-To: <12062@nixpkgs.nixlore.dev>
References: <12062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12062#issuecomment-169272856
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 commits one for each type of work and moved platformio bits into python-packages.  also explicitly made it use python2.7 as it wont run the compile command correctly in pypy.
