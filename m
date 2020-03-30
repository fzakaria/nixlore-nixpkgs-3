From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.alarmdecoder: init at v1.13.9
Date: Mon, 30 Mar 2020 21:34:50 +0000
Message-ID: <83583.c606263934@nixpkgs.nixlore.dev>
In-Reply-To: <83583@nixpkgs.nixlore.dev>
References: <83583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83583#issuecomment-606263934
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually a bit confused. It seems like alarmdecoder doesn't build with Python 3.5 since pytfdi isn't supported for Python 3.5. Should I then make alarmdecoder `disabled = pythonOlder "3.6"`? But it seems like the library works with python2?
