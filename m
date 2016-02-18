From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium/plugins: use jq for extracting the Flash version
Date: Thu, 18 Feb 2016 17:55:51 +0000
Message-ID: <13094.c185834477@nixpkgs.nixlore.dev>
In-Reply-To: <13094@nixpkgs.nixlore.dev>
References: <13094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13094#issuecomment-185834477
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree using `sed` is more fragile and `jq` is better for that, but how on earth did a store path end up in the manifest?
