From: "angus-g" <angus-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: build only with go 1.6
Date: Fri, 15 Apr 2016 00:56:53 +0000
Message-ID: <14709.c210228624@nixpkgs.nixlore.dev>
In-Reply-To: <14709@nixpkgs.nixlore.dev>
References: <14709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14709#issuecomment-210228624
X-GitHub-Login: angus-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Just wondering if it should be `disabled = isGo14 || isGo15` to be in-line with the way terraform does it. (Probably a minor point)
