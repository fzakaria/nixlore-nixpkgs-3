From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9copy: init at 3.0.3
Date: Fri, 26 Jun 2015 10:57:18 +0000
Message-ID: <8435.c115646418@nixpkgs.nixlore.dev>
In-Reply-To: <8435@nixpkgs.nixlore.dev>
References: <8435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8435#issuecomment-115646418
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the KDE Frameworks expressions no longer export implementation details; it is safe to just to add whatever packages you need to the `buildInputs`.
