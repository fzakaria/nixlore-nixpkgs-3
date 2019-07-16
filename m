From: "bhpdt" <bhpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkl-service: init at 2.1.0
Date: Tue, 16 Jul 2019 18:18:10 +0000
Message-ID: <64932.c511928934@nixpkgs.nixlore.dev>
In-Reply-To: <64932@nixpkgs.nixlore.dev>
References: <64932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64932#issuecomment-511928934
X-GitHub-Login: bhpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bot isn't building it since the dependency `mkl` has a proprietary license, but if you check it out locally you can see all 73 test cases pass in both `python2` and `python3` flavors.  

CC @markuskowa @smaret @costrouc
