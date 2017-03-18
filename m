From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Sat, 18 Mar 2017 08:47:34 +0000
Message-ID: <5409.c287526729@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-287526729
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second comment i did is wrong. I followed a tutorial that instated to open the rpm myself and open the ppd, but the script done by Romildo actually corrected this. By the tutorial the ppd inserted tried to reach /opt, wich, of course, doesn't exist. 
But the main problem (wrong protocol selected automatically by cups) is causing the hanging jobs. After modifying it to what was recommended, my printer is printing again (tx Romildo).
