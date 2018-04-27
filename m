From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abootimg: init at 0.6
Date: Fri, 27 Apr 2018 23:54:40 +0000
Message-ID: <39362.c385121354@nixpkgs.nixlore.dev>
In-Reply-To: <39362@nixpkgs.nixlore.dev>
References: <39362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39362#issuecomment-385121354
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For (re-)assembling images, `mkbootimg` from the Android project can be used, but I'm not aware of something "official" for extraction.
There's [imgtool](http://newandroidbook.com/tools/imgtool.html), but that's just a tarfile linked from its website.
