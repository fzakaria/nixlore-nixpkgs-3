From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttable: update from 0.7.2 to 0.8.1
Date: Mon, 01 Feb 2016 10:59:23 +0000
Message-ID: <12732.c177915566@nixpkgs.nixlore.dev>
In-Reply-To: <12732@nixpkgs.nixlore.dev>
References: <12732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12732#issuecomment-177915566
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst thanks for the review

note the link is from `libudev.so.1` to `libudev.so.0`, if I just add udev it to libPath it will not find `libudev.so.0` because `udev` has only `libudev.so.1`

about the link to `/lib64` .. it has not been always like that, will fix it at next update of lighttable
