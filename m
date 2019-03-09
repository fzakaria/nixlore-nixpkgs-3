From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Sat, 09 Mar 2019 10:48:42 +0000
Message-ID: <56904.c471166479@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-471166479
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after a night of thinking, I wonder why my custom kernel does not boot. Because all that is (should be) different is the kernel, build with one damn patch reverted... why doesn't it find the root filesystem? Of course you guys cannot tell me why, but it feels somewhat strange, I think you understand...
