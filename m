From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Thu, 14 May 2020 19:30:34 +0000
Message-ID: <85542.c628843175@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-628843175
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work on Darwin. There's a PR against mrustc that's supposed to fix this, but applying that PR (against mrustc's master branch) doesn't seem to quite fix it either. I'll investigate further.
