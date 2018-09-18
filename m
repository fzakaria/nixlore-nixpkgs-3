From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greybird: remove license cc-by-nc-sa-30
Date: Tue, 18 Sep 2018 07:57:36 +0000
Message-ID: <46802.c422293801@nixpkgs.nixlore.dev>
In-Reply-To: <46802@nixpkgs.nixlore.dev>
References: <46802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46802#issuecomment-422293801
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I suggest putting it in a comment: 
`license = with licenses; [ gpl2Plus ]; # or alternatively: cc-by-nc-sa-30`
