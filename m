From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python gtk can't find icons
Date: Tue, 28 May 2019 08:11:27 +0000
Message-ID: <62140.c496411849@nixpkgs.nixlore.dev>
In-Reply-To: <62140@nixpkgs.nixlore.dev>
References: <62140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62140#issuecomment-496411849
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need `hicolor-icon-theme` for its setup hook which populates `$XDG_ICON_DIRS`.
