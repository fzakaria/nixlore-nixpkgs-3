From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-config-printer: update hash to really upgrade to 1.5.7
Date: Fri, 24 Jun 2016 20:49:57 +0000
Message-ID: <16483.c228458469@nixpkgs.nixlore.dev>
In-Reply-To: <16483@nixpkgs.nixlore.dev>
References: <16483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16483#issuecomment-228458469
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer not to drop the "notify" dependency, but the current situation isn't good either: old (and incorrectly versioned) system-config-printer. Maybe someone can have a look at it? Ubuntu has it working...
