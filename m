From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 forces "breeze" theme for SDDM
Date: Thu, 18 Jan 2018 22:25:24 +0000
Message-ID: <34027.c358802228@nixpkgs.nixlore.dev>
In-Reply-To: <34027@nixpkgs.nixlore.dev>
References: <34027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34027#issuecomment-358802228
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, it's set using `mkDefault` which should mean that it just gets overridden by any other setting. Not sure what's going wrong there.
