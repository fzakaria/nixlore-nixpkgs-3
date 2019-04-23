From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpst: Fix build
Date: Tue, 23 Apr 2019 16:48:11 +0000
Message-ID: <59912.c485884593@nixpkgs.nixlore.dev>
In-Reply-To: <59912@nixpkgs.nixlore.dev>
References: <59912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59912#issuecomment-485884593
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I tried that. Doesn't work...
Well yes that is how it's done but libpst still can't find it. We'll have to use that and also somehow make it find it.
Also there is `pythonPackages.boost` which does the same.
