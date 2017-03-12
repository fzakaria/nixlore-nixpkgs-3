From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide Haproxy with Lua support
Date: Sun, 12 Mar 2017 20:40:47 +0000
Message-ID: <23806.c285974780@nixpkgs.nixlore.dev>
In-Reply-To: <23806@nixpkgs.nixlore.dev>
References: <23806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23806#issuecomment-285974780
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution I would like to see in general is to by default include all dependencies (or alternatively those used by popular distributions), but allow flags to be passed to disable features. 

This way it's possible to first get something working and then in production disable unneeded features.
