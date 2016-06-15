From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox build broken
Date: Wed, 15 Jun 2016 21:42:19 +0000
Message-ID: <16260.c226329010@nixpkgs.nixlore.dev>
In-Reply-To: <16260@nixpkgs.nixlore.dev>
References: <16260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16260#issuecomment-226329010
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Your configuration.nix specifies a newer Linux version than what NixOS 16.03 uses as default, but that was not mentioned in the issue text.)

I believe this was fixed in commit 76ebea5f534b7a3cf4fab61d6d8cb4c3acae4080, which will hit the channels soon.
