From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osxsnarf: init at 0.1.0
Date: Mon, 23 Sep 2019 17:18:38 +0000
Message-ID: <69304.r291931069@nixpkgs.nixlore.dev>
In-Reply-To: <69304@nixpkgs.nixlore.dev>
References: <69304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69304#pullrequestreview-291931069
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually best to avoid running make directly, instead use makeFlags.
