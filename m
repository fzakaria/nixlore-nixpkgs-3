From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.4 -> 0.0.7
Date: Tue, 18 Jun 2019 12:47:55 +0000
Message-ID: <63217.c503102046@nixpkgs.nixlore.dev>
In-Reply-To: <63217@nixpkgs.nixlore.dev>
References: <63217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63217#issuecomment-503102046
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest using ``platforms = platforms.darwin;`` if we know it is working only on darwin.
