From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: init at 1.0.0
Date: Fri, 03 Jan 2020 18:31:10 +0000
Message-ID: <75507.c570657691@nixpkgs.nixlore.dev>
In-Reply-To: <75507@nixpkgs.nixlore.dev>
References: <75507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75507#issuecomment-570657691
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, also tested running this on NixOS. As you said, it's unfortunate that the upstream build process is as impure (downloading lots of stuff via curl).
