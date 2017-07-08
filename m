From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta: fails to run due to missing libgtk-3.so.0
Date: Sat, 08 Jul 2017 17:55:08 +0000
Message-ID: <27241.c313871182@nixpkgs.nixlore.dev>
In-Reply-To: <27241@nixpkgs.nixlore.dev>
References: <27241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27241#issuecomment-313871182
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar Follow all the symbolic links of google-chrome-beta until you end up at an executable and then run ldd on that.
