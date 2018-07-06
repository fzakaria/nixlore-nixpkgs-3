From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.3 -> 5.7.0dr4
Date: Fri, 06 Jul 2018 18:11:21 +0000
Message-ID: <42955.c403108808@nixpkgs.nixlore.dev>
In-Reply-To: <42955@nixpkgs.nixlore.dev>
References: <42955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42955#issuecomment-403108808
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm this is a developer release, and probably not what we want:
https://strongswan.org/download.html
Can you blacklist versions containing `dr` for this package?
