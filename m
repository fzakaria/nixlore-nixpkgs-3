From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare: init at 1.10
Date: Sun, 19 May 2019 21:59:22 +0000
Message-ID: <61706.c493795423@nixpkgs.nixlore.dev>
In-Reply-To: <61706@nixpkgs.nixlore.dev>
References: <61706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61706#issuecomment-493795423
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace thank you for your helpful comments! Looks like I simply missed the tags on github :blush:
I didn't see any mention of running those scripts in the readme/install notes that you mentioned, nor have I worked with those sorts of translations before. I suppose I could just pass `python` or 'gettext' in the `nativeBuildInputs` and then run the script in the `preInstall` phase maybe?
