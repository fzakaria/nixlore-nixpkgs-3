From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gephi: garbled text
Date: Wed, 10 May 2017 09:23:17 +0000
Message-ID: <25639.c300426182@nixpkgs.nixlore.dev>
In-Reply-To: <25639@nixpkgs.nixlore.dev>
References: <25639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25639#issuecomment-300426182
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, it shouldn't be searching /run/opengl-driver on non-NixOS distributions and instead using the host's OpenGL drivers. As for why this is happening and how to fix it, I unfortunately have no clue.
