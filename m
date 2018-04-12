From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt510 binaries broken on 18.03 on non-NixOS
Date: Thu, 12 Apr 2018 18:39:53 +0000
Message-ID: <38832.c380904699@nixpkgs.nixlore.dev>
In-Reply-To: <38832@nixpkgs.nixlore.dev>
References: <38832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38832#issuecomment-380904699
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused why this happens. Looking at the output of `readelf -d` for any of the programs doesn't yield anything suspicious. @ttuegel Do you have any suggestions?
