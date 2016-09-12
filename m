From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: init at 9.11.0
Date: Mon, 12 Sep 2016 06:23:08 +0000
Message-ID: <18507.c246259214@nixpkgs.nixlore.dev>
In-Reply-To: <18507@nixpkgs.nixlore.dev>
References: <18507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18507#issuecomment-246259214
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gcc` leads to the first two checks becoming green, but the darwin build stops after 4MB of log and I don't know how to fix that...
