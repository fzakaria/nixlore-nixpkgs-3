From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nghttp2: 1.16.1 -> 1.17.0
Date: Thu, 15 Dec 2016 17:55:41 +0000
Message-ID: <21029.c267395596@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029#issuecomment-267395596
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
I proposed a light refactor of the nghttp2 definition which doesn't break the 'normal' build but allows for options to be used if desired. See commit `745ea7a` above.
