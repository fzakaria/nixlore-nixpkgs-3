From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update skarnet.org packages
Date: Sun, 26 Mar 2017 20:20:00 +0000
Message-ID: <24363.c289311915@nixpkgs.nixlore.dev>
In-Reply-To: <24363@nixpkgs.nixlore.dev>
References: <24363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24363#issuecomment-289311915
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `platforms` should be restricted for some of the packages (Travis failiure is on Darwin, the build fails to find a C compiler there in `clang` environment)
