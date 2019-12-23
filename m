From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.20 -> 0.4.23
Date: Mon, 23 Dec 2019 14:19:55 +0000
Message-ID: <39852.c568487905@nixpkgs.nixlore.dev>
In-Reply-To: <39852@nixpkgs.nixlore.dev>
References: <39852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39852#issuecomment-568487905
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akru I guess there are two options: if you want to maintain the patchset, we can move it behind an optional boolean attribute (`buildSharedLibs ? false`); otherwise, we can just remove it.
