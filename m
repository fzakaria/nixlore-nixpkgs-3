From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.intelhex init at 2.1
Date: Tue, 27 Jun 2017 20:20:36 +0000
Message-ID: <26581.c311473490@nixpkgs.nixlore.dev>
In-Reply-To: <26581@nixpkgs.nixlore.dev>
References: <26581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26581#issuecomment-311473490
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The sha256 you used for the patch is bad:

~~~
output path ‘/nix/store/b0rbpdjhacn5p96h91hwan2pm9hf67h7-f251aef214daa2116e15ff7f7dcec1639eb12d5b.patch’ has sha256 hash ‘1fiqbha923idibjzdyq9p6xrjwak36yr02pzb7dg8lf1mv0w1cjc’ when ‘02i15qjmcz7mwbwvyj3agl5y7098rag2iwypdilkaadhbslsl9b9’ was expected
~~~
