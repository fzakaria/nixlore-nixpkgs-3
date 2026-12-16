From: "NotHr" <NotHr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 17:33:08 +0000
Message-ID: <598685.c7779834989@nixpkgs.nixlore.dev>
In-Reply-To: <598685@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#issuecomment-7779834989
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216173308.RB9XrtaY6E4WBfeLmn7N5x3U1UHBCTDUIU9RwdHV338@z>

@Guelakais thanks for the review, and sorry about the earlier mixup, some changes werent pushed that time.

pushed everything now. removed subPackages, tests needed git and ps so added those, and excluded fakeagent. added strictDeps to main pkg too and dropped the nodejs_22 pin. pls have a look when free
