From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmmer: 3.1b2 -> 3.2.1
Date: Tue, 13 Nov 2018 09:23:33 +0000
Message-ID: <50284.c438195105@nixpkgs.nixlore.dev>
In-Reply-To: <50284@nixpkgs.nixlore.dev>
References: <50284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50284#issuecomment-438195105
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're at it you could also fix the indentation of `longDescription`. Leading whitespace is automatically stripped with `''` strings so the text can be indented.
