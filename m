From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.3.2 -> 3.3.3
Date: Fri, 02 Nov 2018 16:00:32 +0000
Message-ID: <49583.c435428035@nixpkgs.nixlore.dev>
In-Reply-To: <49583@nixpkgs.nixlore.dev>
References: <49583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49583#issuecomment-435428035
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timeout on x86_64-linux seems to be due to the size of the closure which must be rebuilt. Apart from that, the update looks fine.
