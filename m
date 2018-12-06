From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old Julia versions
Date: Thu, 06 Dec 2018 08:36:12 +0000
Message-ID: <51506.c444791305@nixpkgs.nixlore.dev>
In-Reply-To: <51506@nixpkgs.nixlore.dev>
References: <51506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51506#issuecomment-444791305
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand correctly that the current proposal is (for master):

`julia` → `julia_1` → `julia_10`
`julia_0` → `julia_06` (if the build can be fixed with reasonable effort; please ping me if a PR with a fix exists/ever appears)
drop `julia_07`
