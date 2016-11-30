From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riemann-tools: Riemann health daemon needs `ps`
Date: Wed, 30 Nov 2016 18:51:21 +0000
Message-ID: <19237.c263959977@nixpkgs.nixlore.dev>
In-Reply-To: <19237@nixpkgs.nixlore.dev>
References: <19237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19237#issuecomment-263959977
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service was fixed by #19262 in master and #19735 in 16.09, though as [this comment](https://github.com/NixOS/nixpkgs/pull/19262#commitcomment-19303723) notes, the riemann-tools package itself ought to be fixed.
