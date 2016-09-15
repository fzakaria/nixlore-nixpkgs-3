From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pump.io service: remove
Date: Thu, 15 Sep 2016 02:24:24 +0000
Message-ID: <18615.c247215528@nixpkgs.nixlore.dev>
In-Reply-To: <18615@nixpkgs.nixlore.dev>
References: <18615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18615#issuecomment-247215528
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naive question, is there a motivation for a total removal beside the difficulty to upgrade and the few users?

Even if there are few users, removing the service/package will be troublesome for them.

IMHO, removing services or package because there are a few users is not a healthy position.
First, because "few" is subjective as it is hard to have this kind of information, and second because it means that any "impopular" service/package can disappear any day.
That could result in an unreliable image for NixOS.

If we go for a total removal, this should be documented in the release notes as pump.io was part of the 16.03 release.
