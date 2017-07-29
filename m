From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3: Add C++ compiler support for distutils (on non gcc systems)
Date: Sat, 29 Jul 2017 08:38:39 +0000
Message-ID: <27649.c318814133@nixpkgs.nixlore.dev>
In-Reply-To: <27649@nixpkgs.nixlore.dev>
References: <27649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27649#issuecomment-318814133
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I patched the patch based on the comment you mentioned and did upload it to their issue tracker. My reworked PR now links to the patch I uploaded. I also put a comment in the code mentioning the issue. Did a little test with compiling a C++ `BOOST_PYTHON_MODULE`, which looks fine for 3.4, 3.5 and 3.6.
