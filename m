From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: correct hash
Date: Fri, 07 Dec 2018 09:03:25 +0000
Message-ID: <51646.c445167297@nixpkgs.nixlore.dev>
In-Reply-To: <51646@nixpkgs.nixlore.dev>
References: <51646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51646#issuecomment-445167297
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace thanks! just to make sure, the current version and hash on 18.09 is fine and not broken?

Should be fine since Vivaldi in 18.09 is at `1.15.1147.42-1` and master is at `2.1.1337.51-1`. 
Though I think we should be backporting any browser updates for security.
