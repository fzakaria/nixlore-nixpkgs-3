From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Thu, 15 Mar 2018 13:18:55 +0000
Message-ID: <36927.c373372631@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-373372631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Is the way renames can be done now satisfying for you? Any other objections?
I'd rather not do the renaming by default because I do like the ability to use placeholders such as `{now}`. However, these hinder you from knowing the exact archive name beforehand. And we cannot just rename the latest archive because that could be an earlier one.
