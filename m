From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document design behind `/run/opengl-driver`
Date: Sat, 03 Sep 2016 10:07:36 +0000
Message-ID: <6802.c244538255@nixpkgs.nixlore.dev>
In-Reply-To: <6802@nixpkgs.nixlore.dev>
References: <6802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6802#issuecomment-244538255
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do a back-of-the-envelope calculation as to how much computational/storage resources we’re saving by doing this (provided resource savings are the main motivation)? It would make it easier to understand this trade-off for end users — the fact that a crucial part of my system is impure is pretty disappointing to me :|.
