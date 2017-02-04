From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumSuidSandbox does not work for (non-free) Chrome
Date: Sat, 04 Feb 2017 13:51:07 +0000
Message-ID: <22422.c277447200@nixpkgs.nixlore.dev>
In-Reply-To: <22422@nixpkgs.nixlore.dev>
References: <22422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22422#issuecomment-277447200
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that one needs to use `libredirect` to point Chrome at sandbox helper.
