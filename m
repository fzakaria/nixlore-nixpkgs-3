From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go builder: use removeReferencesTo
Date: Wed, 29 Mar 2017 11:18:31 +0000
Message-ID: <24427.c290059723@nixpkgs.nixlore.dev>
In-Reply-To: <24427@nixpkgs.nixlore.dev>
References: <24427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24427#issuecomment-290059723
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I made that patch myself but forgot to PR it >.>

Potentially the concatMapStrings incantation should live in removeReferencesTo as well?
