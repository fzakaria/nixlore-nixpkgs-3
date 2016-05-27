From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update to latest stable and beta channel
Date: Fri, 27 May 2016 18:43:06 +0000
Message-ID: <15762.c222223614@nixpkgs.nixlore.dev>
In-Reply-To: <15762@nixpkgs.nixlore.dev>
References: <15762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15762#issuecomment-222223614
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably we just need to do a `s/([^:])(isnan)\>/\1std::\2/` for the dev version, what was the file where you got the error?
