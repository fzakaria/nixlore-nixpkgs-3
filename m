From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectd: patch deprecated usage of readdir_r()
Date: Sun, 25 Sep 2016 17:31:39 +0000
Message-ID: <18956.c249434522@nixpkgs.nixlore.dev>
In-Reply-To: <18956@nixpkgs.nixlore.dev>
References: <18956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18956#issuecomment-249434522
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

collectd used to do `Wno-error=deprecated-declarations` to work around this problem, but that was removed in 63052c11261290b8db2f0a9bf024207d3e3354de cc @fpletz
