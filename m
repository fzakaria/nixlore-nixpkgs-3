From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: init at 0.20.3
Date: Thu, 22 Dec 2016 09:57:52 +0000
Message-ID: <21339.c268762876@nixpkgs.nixlore.dev>
In-Reply-To: <21339@nixpkgs.nixlore.dev>
References: <21339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21339#issuecomment-268762876
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

travis-ci build fails because the compilation takes too long and no output from crystal compiler.
I wonder if hydra will also kill this? If it does, I will try to find a method to make crystal compiler output something while compiling.
