From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/weechat: add setuid wrapper for `screen' to ensure true multiuser capabilities
Date: Wed, 17 Oct 2018 21:46:24 +0000
Message-ID: <48131.c430801084@nixpkgs.nixlore.dev>
In-Reply-To: <48131@nixpkgs.nixlore.dev>
References: <48131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48131#issuecomment-430801084
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this properly fixes multi-user support, so I backported this as bfb61a770929668ee22848ce578f8d0ca4738536
