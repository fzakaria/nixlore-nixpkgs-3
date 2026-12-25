From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nori, nori-cli: init at 1.3.5
Date: Fri, 25 Dec 2026 10:06:26 +0000
Message-ID: <585652.c8063061678@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#issuecomment-8063061678
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juanqp07 Not entirely sure this is relevant to this. But there was a PR merged upstream 2 days ago to release on flathub and f droid, one of the things changed is that they built skia themselves instead of using the prebuilt one, seemingly only for the flathub version because of policy requiring it.

Might be worth a look, might be not, didnt have too much time to check it out in detail but wanted to mention it just in case: https://github.com/norifm/nori/pull/461
