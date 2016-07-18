From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator unusable
Date: Mon, 18 Jul 2016 14:03:42 +0000
Message-ID: <17057.c233337585@nixpkgs.nixlore.dev>
In-Reply-To: <17057@nixpkgs.nixlore.dev>
References: <17057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17057#issuecomment-233337585
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the "No valid kits found" error is by design. The qtcreator package doesn't bundle a Qt toolkit, you have to install that yourself.

The segfault however... is not by design :-) When I run qtcreator from master branch, I don't get any text in the menus. So when I enter the "Tools" menu, it's all blank. If I select the location where I know "Options" is (last entry), I get the segfault.
