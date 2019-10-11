From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0.0.4
Date: Fri, 11 Oct 2019 22:16:14 +0000
Message-ID: <70763.r300950461@nixpkgs.nixlore.dev>
In-Reply-To: <70763@nixpkgs.nixlore.dev>
References: <70763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70763#pullrequestreview-300950461
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add `doCheck = true;` so we can run the test?
* https://github.com/cjfloss/envelope/blob/master/tests/meson.build#L33
