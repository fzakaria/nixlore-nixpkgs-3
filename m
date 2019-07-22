From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.3.0 -> 0.4.1
Date: Mon, 22 Jul 2019 07:28:40 +0000
Message-ID: <63889.c513674295@nixpkgs.nixlore.dev>
In-Reply-To: <63889@nixpkgs.nixlore.dev>
References: <63889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63889#issuecomment-513674295
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because you cannot run qt applications directly - they have to be installed in the environment. I have just merged the backport, so you should see the new version in 19.03 soon.
