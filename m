From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: Patch file to get rid of python error
Date: Thu, 14 Feb 2019 19:41:06 +0000
Message-ID: <55769.c463764174@nixpkgs.nixlore.dev>
In-Reply-To: <55769@nixpkgs.nixlore.dev>
References: <55769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55769#issuecomment-463764174
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's not even that crazy a posteriori — it needs to know where comment ends anyway, so it needs to decode every byte including comments. It just happens to have strong opinions on text encoding…
