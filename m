From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: init at 0.52
Date: Fri, 18 May 2018 17:59:28 +0000
Message-ID: <40730.c390285422@nixpkgs.nixlore.dev>
In-Reply-To: <40730@nixpkgs.nixlore.dev>
References: <40730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40730#issuecomment-390285422
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found similar comments - but of course nothing official by Apple.
Your fix looks good - better not use `fdatasync` at all.
