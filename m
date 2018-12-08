From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 08 Dec 2018 11:48:26 +0000
Message-ID: <51444.c445453417@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444#issuecomment-445453417
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning thanks for reporting issues here. I think that's good to do, though I think we should only focus on the blocking type of issues. Minor breakage is dealt with on master. A failing test is not good, though that might be handled more swiftly on master as well.

This merge will cause a lot more breakage of Python packages due to package set updates which includes some broken updates as well.
