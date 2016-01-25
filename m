From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix set-source-date-epoch-to-latest
Date: Mon, 25 Jan 2016 10:47:34 +0000
Message-ID: <12602.c174467669@nixpkgs.nixlore.dev>
In-Reply-To: <12602@nixpkgs.nixlore.dev>
References: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602#issuecomment-174467669
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I feel that the warning string as-is in this PR is not particularly useful. The warning gives no indication about the nature and/or severity of the problem, i.e. it doesn't say what it _means_ for `$sourceRoot` to be missing. Also, the warning gives no indication what users are supposed to do about it.
