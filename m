From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] KDE: Add KMyMoney
Date: Sat, 28 Apr 2018 11:49:58 +0000
Message-ID: <39647.c385169261@nixpkgs.nixlore.dev>
In-Reply-To: <39647@nixpkgs.nixlore.dev>
References: <39647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39647#issuecomment-385169261
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. As for MPIR — seems fine, as far as I remember it is for eventual use in Sage, size doesn't matter that much.

2. Maybe copy-paste the upstream «Alkimia is the infrastructure for common storage and business logic that will be used by all financial applications in KDE. The target is to share financial related information over application bounderies. » as `longDescription` for Alkimia? The current `description` makes me want to look up the homepage to find out what it actually is (then I do, and despair).

3. We need to do something about the notion of maintenance, in the that the initial definition are people who can be asked because they know what is going on in the expression, and then everyone has different interpretations.
