From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: init at 0.12.0
Date: Fri, 15 Jan 2016 14:18:10 +0000
Message-ID: <12301.c171972019@nixpkgs.nixlore.dev>
In-Reply-To: <12301@nixpkgs.nixlore.dev>
References: <12301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12301#issuecomment-171972019
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like blist doesn't support pypy : https://github.com/DanielStutzbach/blist/issues/68

I added `disabled = isPyPy;` to the package.
