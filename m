From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quaternion seems to miss some (runtime) qt dependencies
Date: Thu, 29 Mar 2018 10:22:10 +0000
Message-ID: <37697.c377191883@nixpkgs.nixlore.dev>
In-Reply-To: <37697@nixpkgs.nixlore.dev>
References: <37697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37697#issuecomment-377191883
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it has something to do with the graphics driver as that seems to be the last thing loaded before the crash. Can you by chance try on other hardware?
