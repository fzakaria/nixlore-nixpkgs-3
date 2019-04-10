From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods-beta: init at 1.7.0.beta.3
Date: Wed, 10 Apr 2019 20:17:53 +0000
Message-ID: <59252.c481845891@nixpkgs.nixlore.dev>
In-Reply-To: <59252@nixpkgs.nixlore.dev>
References: <59252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59252#issuecomment-481845891
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer Are you talking about the subject, or the body? I'm not aware of guidelines around the commit message body, and the subject should follow guidelines.

I know our guidelines say to use the package name, not the attribute name, but I went back and checked the commit that introduced `nodejs_11_x` (because that's the same scenario, where the package already exists but we're introducing a different attribute for a new version) and it did what I did here, which is use the attribute name with the `init` style.
