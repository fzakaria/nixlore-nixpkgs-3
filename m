From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime3: fix gksu support
Date: Sun, 16 Jun 2019 23:20:29 +0000
Message-ID: <63236.c502494153@nixpkgs.nixlore.dev>
In-Reply-To: <63236@nixpkgs.nixlore.dev>
References: <63236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63236#issuecomment-502494153
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the `libredirect` patch alone is sufficient to fix pkexec calls.
