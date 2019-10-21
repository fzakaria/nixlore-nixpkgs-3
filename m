From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: build with gl2ps
Date: Mon, 21 Oct 2019 19:33:10 +0000
Message-ID: <70772.c544671456@nixpkgs.nixlore.dev>
In-Reply-To: <70772@nixpkgs.nixlore.dev>
References: <70772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70772#issuecomment-544671456
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmplt Expand the list — there are three neutral checks, and if you look into details, you see that the attributes are not built because the evaluation complains there is a broken dependency.
