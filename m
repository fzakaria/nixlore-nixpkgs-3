From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Remove Qt 5.3
Date: Sat, 19 Sep 2015 15:28:23 +0000
Message-ID: <9943.c141679583@nixpkgs.nixlore.dev>
In-Reply-To: <9943@nixpkgs.nixlore.dev>
References: <9943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9943#issuecomment-141679583
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding linssid breaking with newer Qt.
- Isn't the fact that linssid depends on qt53 enough to keep qt53 around? (That's part of the cool thing about nix -- multiple versions can (trivially) co-exist.)
- If upstream (linssid) isn't active enough to keep the project working as its dependencies move forward, it can die.

I have no strong opinion and would be OK with the merge. Just wondering how much trouble it would be to keep qt53 around a little longer so that we don't break linssid...
