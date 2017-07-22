From: "kwquick" <kwquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ABC verifier library in addition to the executable.
Date: Sat, 22 Jul 2017 04:52:33 +0000
Message-ID: <27198.c317155165@nixpkgs.nixlore.dev>
In-Reply-To: <27198@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198#issuecomment-317155165
X-GitHub-Login: kwquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not modify the existing package because it uses the name "abc-verifier", but applications wishing to link against libabc would look for the package by the name "abc".
