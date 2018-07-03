From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: make owner and repo accessible
Date: Tue, 03 Jul 2018 23:20:49 +0000
Message-ID: <42771.c402318742@nixpkgs.nixlore.dev>
In-Reply-To: <42771@nixpkgs.nixlore.dev>
References: <42771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42771#issuecomment-402318742
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks incomplete: you don't pass through the information that the `owner` and `repo` are on github.com. How would you know that? If the answer is _by looking at the URL_, then you could split `owner`, `repo` and `rev` from the URL as well.
