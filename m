From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grab-site: init at 2.1.11
Date: Fri, 14 Dec 2018 19:10:45 +0000
Message-ID: <51986.c447424747@nixpkgs.nixlore.dev>
In-Reply-To: <51986@nixpkgs.nixlore.dev>
References: <51986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51986#issuecomment-447424747
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ludios_wpull` fails to build with Python 2.

Add `disabled = ! isPy3k;`
