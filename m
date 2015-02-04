From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add uWSGI application server
Date: Wed, 04 Feb 2015 21:43:25 +0000
Message-ID: <5277.c72945865@nixpkgs.nixlore.dev>
In-Reply-To: <5277@nixpkgs.nixlore.dev>
References: <5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5277#issuecomment-72945865
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to enforce you to use Python packages of the same version as Python uWSGI was compiled with. Well, it's not _enforcing_ you in reality (you can as well return your own evil package), but this way you wouldn't bother about version mismatches -- if uWSGI's Python changes, so will input to your function, and hence, versions of your packages.
