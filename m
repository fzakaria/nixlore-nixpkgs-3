From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set MAIL to mailspool
Date: Mon, 02 Mar 2015 11:58:02 +0000
Message-ID: <6571.c76700074@nixpkgs.nixlore.dev>
In-Reply-To: <6571@nixpkgs.nixlore.dev>
References: <6571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6571#issuecomment-76700074
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the module for postfix is entirely the wrong place to configure a setting that concerns mail readers.
