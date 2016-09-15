From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbound service improvements
Date: Thu, 15 Sep 2016 15:28:53 +0000
Message-ID: <18630.c247361890@nixpkgs.nixlore.dev>
In-Reply-To: <18630@nixpkgs.nixlore.dev>
References: <18630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18630#issuecomment-247361890
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO `/dev/urandom` should be used everywhere. See http://www.2uo.de/myths-about-urandom/ for in-depth information on the topic.

Regarding static uids: Should not be needed for this service.
