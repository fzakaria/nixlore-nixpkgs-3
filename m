From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Tue, 06 Aug 2019 19:39:31 +0000
Message-ID: <65223.c518813875@nixpkgs.nixlore.dev>
In-Reply-To: <65223@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#issuecomment-518813875
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't have time to try other things this week, unfortunately. Try what @yegortimoshenko said, or attach a debugger on xsane, break on `execve` and or `system` and figure out what exactly is calling convert.
I checked quickly that no library in the dependency tree of libsane-utsushi.so contains the string convert except in human readable sentences or as an absolute path.
