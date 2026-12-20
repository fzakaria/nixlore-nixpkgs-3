From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiiudownloader{,-unwrapped}: init at 3.3
Date: Sun, 20 Dec 2026 23:32:17 +0000
Message-ID: <605149.r6433174018@nixpkgs.nixlore.dev>
In-Reply-To: <605149@nixpkgs.nixlore.dev>
References: <605149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605149#pullrequestreview-6433174018
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. My only hesitation is the `postBuild`. Is there a way to vendor that database so we don't need to curl it?
