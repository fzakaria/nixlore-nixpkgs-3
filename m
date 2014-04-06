From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Further improve `mutableUsers = true`
Date: Sun, 06 Apr 2014 15:22:12 +0000
Message-ID: <1723.c39671088@nixpkgs.nixlore.dev>
In-Reply-To: <1723@nixpkgs.nixlore.dev>
References: <1723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1723#issuecomment-39671088
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, no. IIRC we already use comment for the description of the user, so we'd have to get rid of that feature or stuff the hash and the comment inside that field.
