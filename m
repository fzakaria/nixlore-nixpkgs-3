From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: remove dead npapi plugin code
Date: Sun, 19 Apr 2020 08:25:23 +0000
Message-ID: <85307.c616074954@nixpkgs.nixlore.dev>
In-Reply-To: <85307@nixpkgs.nixlore.dev>
References: <85307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85307#issuecomment-616074954
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be fine to keep the `throw` unless more complaints arise. I've removed the options from HM so people's configurations should now build OK again. But for future changes like this it would good to have a grace period during which a warning is printed instead of immediately going for a hard error.
