From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: security.pam: Rename enableU2F and add opts
Date: Sun, 13 May 2018 20:14:36 +0000
Message-ID: <40455.c388652910@nixpkgs.nixlore.dev>
In-Reply-To: <40455@nixpkgs.nixlore.dev>
References: <40455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40455#issuecomment-388652910
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered using type "listOf str"? (It allows merging multiple definitions.)
