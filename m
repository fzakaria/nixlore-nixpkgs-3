From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Should statically link against jemalloc on OSX
Date: Fri, 07 Jul 2017 21:08:11 +0000
Message-ID: <27223.c313793343@nixpkgs.nixlore.dev>
In-Reply-To: <27223@nixpkgs.nixlore.dev>
References: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223#issuecomment-313793343
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamessan The burden of proof is on the reporter of an issue to show there is a problem. Sometimes a crashing program is that, sometimes it is not. In this case it is not. 

I am referring to the documentation related to all the symbols used in that program. So, there are relevant POSIX standards, MacOSX platform documentation, etc.

@ilovezfs Except you are likely wrong. It will likely also break in the statically linked case, even though your tests say that it won't. It only tells me that your tests are not good enough or that you are lucky. 

If you loved your users, you would warn them about possible data loss and data corruption, not make them happy with something which is nothing more than an illusion.
