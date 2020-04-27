From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git man page references files that do not exist
Date: Mon, 27 Apr 2020 06:53:07 +0000
Message-ID: <86022.c619769012@nixpkgs.nixlore.dev>
In-Reply-To: <86022@nixpkgs.nixlore.dev>
References: <86022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86022#issuecomment-619769012
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 well this is odd - since the store path exists, it means that those files don't make it into the installed package, either because they were never added or because they were removed. The former seems more likely.
Either way I don't have time to look into this now :(
