From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird + enigmail fails decrypt/encrypt/sign message
Date: Sun, 26 Mar 2017 08:31:05 +0000
Message-ID: <22120.c289266215@nixpkgs.nixlore.dev>
In-Reply-To: <22120@nixpkgs.nixlore.dev>
References: <22120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22120#issuecomment-289266215
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the exact same symptoms. Not using `keychain` to auto-start `gpg-agent` fixed the issue.
