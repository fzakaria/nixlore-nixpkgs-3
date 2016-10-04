From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` and `w` doesn't show the X session and X consoles when using slim or SDDM for DM
Date: Tue, 04 Oct 2016 12:56:31 +0000
Message-ID: <19220.c251379945@nixpkgs.nixlore.dev>
In-Reply-To: <19220@nixpkgs.nixlore.dev>
References: <19220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19220#issuecomment-251379945
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be a missing pam module? Like `pam_lastlog`?
