From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.autoUpdateApps
Date: Mon, 20 May 2019 09:32:17 +0000
Message-ID: <61717.c493910413@nixpkgs.nixlore.dev>
In-Reply-To: <61717@nixpkgs.nixlore.dev>
References: <61717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61717#issuecomment-493910413
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Thanks for the PR! Could you add a paragraph to `nixos/modules/services/web-apps/nextcloud.xml` explaining apps are currently installed imperatively, and link to the options introduced in this PR?

Maybe also enable it in the tests, so we hit the code paths there (even though we obviously can't test timers get fired)
