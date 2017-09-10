From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ParaView: 4.0.1 -> 5.4.0
Date: Sun, 10 Sep 2017 16:31:52 +0000
Message-ID: <29214.c328354191@nixpkgs.nixlore.dev>
In-Reply-To: <29214@nixpkgs.nixlore.dev>
References: <29214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29214#issuecomment-328354191
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package could probably benefit from splitting the outputs.  However, I have no idea what is supposed to go where.  Also, a lot of cmake stuff is still present in the $out/lib directory.

I gathered the directory structure here:
https://gist.github.com/timor/b9bd60cca41819d6071249c3fde0eefe
